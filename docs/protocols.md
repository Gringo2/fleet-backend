# Protocol Development Guide

Traccar supports over 600 protocols. This guide explains how to implement a new protocol for the Traccar backend.

## 1. Core Concepts

All protocols are located in `org.traccar.protocol`. A typical implementation consists of:
- **`[Name]Protocol.java`**: Defines the protocol name and the Netty pipeline (TCP/UDP ports).
- **`[Name]ProtocolDecoder.java`**: Parses the incoming raw data (binary or text) into `Position` objects.
- **`[Name]ProtocolEncoder.java`** (Optional): Encodes commands (e.g., ignition off) into the device's specific format.
- **`[Name]FrameDecoder.java`** (Optional): Handles TCP fragmentation/framing.

## 2. Implementation Steps

### Step A: Define the Protocol
Extend `BaseProtocol` to register the server and ports.

```java
public class MyProtocol extends BaseProtocol {
    public MyProtocol() {
        addServer(new TrackerServer(false, getName()) {
            @Override
            protected void addProtocolHandlers(PipelineBuilder pipeline, Config config) {
                pipeline.addLast(new MyFrameDecoder()); // Optional
                pipeline.addLast(new MyProtocolDecoder(MyProtocol.this));
            }
        });
    }
}
```

### Step B: The Decoder
The `ProtocolDecoder` is where the heavy lifting happens. You typically use `Pattern` (for text) or `ByteBuf` (for binary).

```java
public class MyProtocolDecoder extends BaseProtocolDecoder {
    public MyProtocolDecoder(Protocol protocol) {
        super(protocol);
    }

    @Override
    protected Object decode(Channel channel, SocketAddress remoteAddress, Object msg) throws Exception {
        ByteBuf buf = (ByteBuf) msg;
        // 1. Parse unique ID
        String id = buf.readCharSequence(15, StandardCharsets.US_ASCII).toString();
        DeviceSession deviceSession = getDeviceSession(channel, remoteAddress, id);
        if (deviceSession == null) return null;

        // 2. Create Position object
        Position position = new Position(getProtocolName());
        position.setDeviceId(deviceSession.getDeviceId());
        
        // 3. Set attributes (time, lat, lon, etc.)
        position.setTime(new Date(buf.readLong()));
        position.setValid(true);
        position.setLatitude(buf.readFloat());
        position.setLongitude(buf.readFloat());

        return position;
    }
}
```

## 3. Testing Your Protocol

Traccar has a built-in testing framework.
1. Create a `src/test/java/org/traccar/protocol/MyProtocolDecoderTest.java`.
2. Use `verifyPositions` to check if your hex/text strings decode to the expected values.

```java
public class MyProtocolDecoderTest extends ProtocolTest {
    @Test
    public void testDecode() throws Exception {
        MyProtocolDecoder decoder = new MyProtocolDecoder(new MyProtocol());
        verifyPosition(decoder, binary("494430313233343536373839..."),
            position("2023-01-01 12:00:00", true, 48.85, 2.34));
    }
}
```

## 4. Best Practices
- **Device Sessions**: Always use `getDeviceSession` to associate data with a device.
- **Buffer Management**: Be careful with `ByteBuf` read indices.
- **Protocol Encoders**: If your device supports commands, implement `BaseProtocolEncoder` to translate Traccar commands into binary packets.
