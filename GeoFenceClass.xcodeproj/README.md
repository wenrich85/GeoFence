# GeoFence Class

A SwiftUI demonstration app that showcases geofencing capabilities using CoreLocation framework on iOS. This app monitors when users enter or exit a defined circular geographic region and logs these events in real-time.

## Features

- 📍 **Geofence Monitoring**: Set up circular regions and monitor entry/exit events
- 🔔 **Real-time Event Tracking**: View entry and exit events as they happen
- 📝 **Event History**: Browse a chronological log of all geofence events
- 🔐 **Location Permissions**: Proper handling of location authorization states
- 🎯 **Predefined Location**: Currently configured to monitor a region near San Diego (coordinates: 32.708333, -117.155722)

## Architecture

This project follows the MVVM (Model-View-ViewModel) pattern with a clean separation of concerns:

### Components

- **GeoFenceScreen**: Main SwiftUI view displaying status, events, and controls
- **GeoFenceViewModel**: Manages app state and coordinates between the view and service
- **GeoFenceService**: Handles CoreLocation interactions and geofence monitoring
- **GeoFenceModel**: Data model representing individual geofence events

### Key Technologies

- **SwiftUI**: Modern declarative UI framework
- **CoreLocation**: Geofencing and location monitoring
- **Combine**: Reactive data flow between service and view model
- **Swift Concurrency**: Modern async patterns where applicable

## Requirements

- iOS 14.0+
- Xcode 13.0+
- Swift 5.5+
- Device with location services capability (geofencing may not work in Simulator)

## Setup

1. Clone or download this repository
2. Open the project in Xcode
3. Build and run on a physical device (recommended for best results)

### Important: Location Permissions

The app requires "Always Allow" location permissions to monitor geofences in the background. Make sure to:

1. Tap "Request Permissions" in the app
2. Select "Allow While Using App" or "Always Allow" in the system dialog
3. For background monitoring, you must select "Always Allow"

## Usage

1. **Request Permissions**: Tap this button first to authorize location access
2. **Start**: Begin monitoring the predefined geofence region
3. **Stop**: Stop monitoring the geofence
4. **Clear log**: Remove all events from the history list

The app will display:
- Current monitoring status
- Most recent event
- Full history of entry/exit events with timestamps

## Configuration

To monitor a different location, modify the coordinates in `GeoFenceViewModel.swift`:

```swift
func startGeo() {
    let center: CLLocationCoordinate2D = CLLocationCoordinate2D(
        latitude: 32.708333,  // Your latitude
        longitude: -117.155722 // Your longitude
    )
    let radius: CLLocationDistance = 2000 // Radius in meters
    service.startGeoFence(center: center, radius: radius, id: "School")
}
```

## How It Works

1. **Service Layer**: `GeoFenceService` wraps CoreLocation's geofencing APIs and publishes status updates
2. **ViewModel**: `GeoFenceViewModel` subscribes to service updates using Combine and maintains the event log
3. **View**: `GeoFenceScreen` observes the view model and reactively updates the UI

## Code Structure

```
GeoFenceClass/
├── GeoFenceClassApp.swift     # App entry point
├── GeoFenceScreen.swift        # Main UI view
├── GeoFenceViewModel.swift     # View model layer
├── GeoFenceService.swift       # CoreLocation service
├── GeoFenceModel.swift         # Event data model
└── ContentView.swift           # (Unused starter view)
```

## Notes

- Geofencing works best on physical devices with cellular connectivity
- The iOS Simulator has limited location simulation capabilities
- Background geofence monitoring requires "Always Allow" location permission
- Events may have some delay depending on device motion and battery optimization

## License

This is a demonstration project for educational purposes.

## Author

Created by Wendell Richards on 2/7/26
