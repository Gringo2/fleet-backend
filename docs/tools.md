# Development Tools

Traccar includes several python scripts in the `tools/` directory to assist with testing and development.

## 1. Test Generator (`test-generator.py`)
Simulates a device moving along a path in Paris.
- **Usage**: Edit the script to set the target server and device ID, then run: `python3 test-generator.py`.
- **Purpose**: Great for visually verifying map updates and WebSocket connections without real hardware.

## 2. Integration Test (`test-integration.py`)
A comprehensive script that acts as an integration test suite.
- **Function**: It sends data for various protocols and checks if the server decodes it correctly.
- **Usage**: Used by CI/CD pipelines to prevent regressions.

## 3. Performance Test (`test-performance.py`)
Designed to stress-test the server.
- **Function**: Spawns multiple threads to simulate high concurrency.
- **Usage**: `python3 test-performance.py [connections] [duration]`

## 4. Documentation Server (`serve_docs.py`)
Automatically finds an available port and serves the documentation.
- **Usage**: `python3 tools/serve_docs.py [directory] [start_port]`
- **Features**: 
    - Scans for the first free port (starting from 4000).
    - Uses `docsify-cli` for live preview if installed, otherwise falls back to Python's built-in server.
    - Automatically opens your default web browser to the server URL.

## 5. Other Utilities
- `config-doc.py`: Generates configuration documentation from `Keys.java`.
- `test-photo.sh`: Simulates an image upload (for protocols that support media).
