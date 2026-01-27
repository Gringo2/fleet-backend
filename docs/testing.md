# Testing Guide - Traccar Backend

This guide explains how to write and run tests for the Traccar backend, with a focus on protocol decoders.

## 1. Protocol Decoder Tests

Most contributions to Traccar involve adding or modifying protocol decoders. These are tested using `ProtocolTest` which provides helper methods to verify decoding logic without a running database or network.

### How to add a new protocol test:

1.  **Create a test class** in `src/test/java/org/traccar/protocol/` (e.g., `Gps103ProtocolDecoderTest.java`).
2.  **Inherit** from `ProtocolTest`.
3.  **Implement** the test method using `verifyPosition` or `verifyPositions`.

### Example Test:

```java
public class Gps103ProtocolDecoderTest extends ProtocolTest {

    @Test
    public void testDecode() throws Exception {
        Gps103ProtocolDecoder decoder = new Gps103ProtocolDecoder(new Gps103Protocol());

        // Test with a sample hex or text string
        verifyPosition(decoder, text(
                "(012345678901234BP05000012345678901234567123456701234567123456)"));
        
        // You can also verify specific attributes
        verifyAttribute(decoder, text("..."), "power", 12.5);
    }
}
```

### Helper Methods:
- `text(String... data)`: Concatenates strings into a single text packet.
- `binary(String... hex)`: Parses hex strings into a `ByteBuf`.
- `verifyPosition(decoder, packet)`: Asserts that the packet decodes into a single valid `Position` object with reasonable coordinates and timestamps.
- `verifyAttributes(decoder, packet)`: Only verifies that attributes are correctly parsed.

## 2. Running Tests

### Using Gradle:
To run all tests:
```bash
./gradlew test
```

To run a specific test class:
```bash
./gradlew test --tests org.traccar.protocol.Gps103ProtocolDecoderTest
```

## 3. Best Practices
- **Use Real Data**: Always use raw packets captured from actual devices for testing.
- **Coverage**: Test both standard location updates and special alerts (SOS, Low Battery).
- **Edge Cases**: Include tests for invalid data or partial packets if the protocol handles them.
