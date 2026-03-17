# ios-widgetkit-20260317-123815-qpi9d3

A production-oriented, minimal SwiftUI + WidgetKit sample implemented in MVVM. The app explains core WidgetKit concepts and the widget extension renders rotating facts using a timeline provider.

## Selected Feature
- **WidgetKit**

## Architecture
- `Sources/App`: SwiftUI app layer (`WidgetPulseApp`, `WidgetDashboardView`, `WidgetDashboardViewModel`)
- `Sources/Shared`: shared domain model and provider protocol (`FeatureFact`, `FeatureFactProviding`)
- `Sources/Widget`: WidgetKit extension (`TimelineProvider`, `Widget`, `WidgetBundle`)
- `Tests`: view model unit tests using dependency injection and a mock provider

## Run
1. Generate the Xcode project:
   ```bash
   xcodegen generate
   ```
2. Open `WidgetPulse.xcodeproj`, run `WidgetPulseApp`.
3. Add **WidgetPulse Facts** from the iOS widget gallery.

## Apple Documentation Used
- https://developer.apple.com/documentation/widgetkit
- https://developer.apple.com/documentation/widgetkit/timelineprovider
- https://developer.apple.com/documentation/widgetkit/creating-a-widget-extension
