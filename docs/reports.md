# Reporting Engine

Traccar includes a flexible reporting engine capable of generating summary data, trip logs, and event history in various formats.

## 1. Architecture

The core logic resides in `org.traccar.reports`.
- **API Layer**: `ReportResource.java` handles the HTTP requests (e.g., `/api/reports/trips`).
- **Providers**: Each report type has a "Provider" class (e.g., `TripsReportProvider`) that extracts data from the database.
- **Writers**: The raw data is passed to a specific writer (Excel, CSV, JSON) for formatting.

## 2. Report Types
- **Summary**: Aggregated data like total distance, max speed, and engine hours.
- **Trips**: Detected trips based on ignition status and motion.
- **Stops**: Detected stops where the device was stationary.
- **Route**: Raw path data with all recorded positions.
- **Events**: List of system events (geofence, alarms, maintenance).

## 3. Customizing Reports

### Adding a New Column
To add a column to the Excel export:
1.  Verify the data is available in the Model (e.g., `Position.java`).
2.  Modify the corresponding ReportProvider (e.g., `TripsReportProvider`).
3.  Add the cell mapping in the `org.traccar.reports.common.ReportUtils` class or the specific report builder.
