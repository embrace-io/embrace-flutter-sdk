# 4.10.0

* Updated Embrace Android SDK to 9.5.0
* Updated Embrace iOS SDK to 7.2.0
* Raised the minimum supported iOS version to 15.0, as required by Embrace Apple SDK 7.x
* `embrace_android` now compiles against Android SDK 37. Apps must use `compileSdk` 37 or higher
* Updated `dartastic_opentelemetry_api` to 1.0.0-rc.4
* Added `addUserSessionProperty`, `removeUserSessionProperty`, `endUserSession` and `getCurrentUserSessionId`, plus a `PropertyScope` enum (`userSession`, `process`, `permanent`), to match the naming in Embrace Android SDK 9.x and Apple SDK 7.x
* Deprecated `addSessionProperty`, `removeSessionProperty`, `endSession` and `getCurrentSessionId`. They forward to the new user session methods
* `endSession(clearUserInfo: true)` now clears only the user identifier and user personas, and is now honored on iOS
* Deprecated `setUserName`, `clearUserName`, `setUserEmail` and `clearUserEmail`. They no longer do anything on iOS or Android and will be removed in a future release. User name and email are not supported by Embrace Apple SDK 7.x, and the Android behavior has been aligned to match. Use `setUserIdentifier`, user personas, or user session properties instead
* Added `Embrace.disable()` to shut down the SDK at runtime. This stops the native SDK and the Dart-side instrumentation
* Added slow and frozen frame detection. Slow frames (over 16ms build or raster time) are reported in batches as a `slow-frames` log, and frozen frames (700ms or more) as a `frozen-frame` warning log. Both include the current route when `EmbraceNavigationObserver` is in use
* Added Dart UI isolate hang detection. Hangs of 700ms or more are recorded as an `emb-dart-isolate-hang` span
* Added an `emb-app-background` span that is recorded while the app is in the background

# 4.9.0

* Added a screen-load span to `EmbraceNavigationObserver`, timed from the last user touch to the first frame of the new route
* Bug fixes
* Updated Embrace iOS SDK to 6.21.0

# 4.8.0

* Version bump

# 4.7.0

* Added `EmbraceStartupTracker` for automatic time-to-first-frame span instrumentation
* Added time-to-interactive (TTI) span instrumentation to `EmbraceNavigationObserver`
* Moved `EmbraceGoRouterObserver` to the standalone `embrace_go_router` package

# 4.6.0

* Added OpenTelemetry API compliance: `EmbraceOTelFactory`, `EmbraceTracerProvider`, `EmbraceTracer`, `EmbraceLoggerProvider`, and `EmbraceLogger` are now registered with `dartastic_opentelemetry_api` on `Embrace.start()`
* Added `addSpanExporter` and `addLogRecordExporter` to configure OTLP export destinations from Dart
* Added W3C traceparent header injection in `EmbraceHttpClient`

# 4.5.0

* Updated Embrace iOS SDK to 6.17.1
* Fixed embrace_dio not recording HTTP error responses with status code

# 4.4.0

* Updated Embrace Android SDK to 8.2.0
* Updated Embrace iOS SDK to 6.16.3

# 4.3.0

* Updated Embrace Android SDK to 7.9.2
* Updated Embrace iOS SDK to 6.14.1
* Added `recordSpan` feature which will run code then record a span and then return the result of the code that was ran

# 4.2.0

* Updated Embrace Android SDK to 7.7.0
* Fixed w3cTraceparent header not being set in Dio/HttpClient requests when network spans forwarding enabled

# 4.1.0

* Updated Embrace Android SDK to 7.3.0
* Updated Embrace iOS SDK to 6.8.5

# 4.0.1

* Fixed crash in Dio interceptors when SDK is disabled but interceptor is applied

# 4.0.0

* Updated Embrace Android SDK to 7.1.0
* Updated Embrace iOS SDK to 6.8.1
* Added ability to access trace ID for spans

# 3.2.0

* Updated Embrace Android SDK to 6.14.0.

# 3.1.0

* Updated Embrace iOS SDK to 6.5.0.

# 3.0.1

* Updated Embrace iOS SDK to 6.4.2.

# 3.0.0

* Updated Embrace Android SDK to 6.13.0.
* Updated Embrace iOS SDK to 6.4.0.
* Added Tracing API for capturing spans/events

# 2.0.0

* Removed deprecated functions.
* Added support for AGP 8.
* Updated Embrace Android SDK to 6.4.0. Updated the minimum Android version supported to 21.
* Updated Embrace iOS SDK to 5.25.0.

# 1.5.0

* Added getCurrentSessionId() method to get the ID of the current session.
* Renamed some functions to improve consistency between the Embrace SDKs (old names have been deprecated).
* Updated Embrace Android SDK to 5.24.0
* Updated Embrace iOS SDK to 5.23.1

# 1.4.0

* Added logHandledDartError() method to record exceptions that have been handled.
* Updated Embrace Android SDK to 5.22.0
* Updated Embrace iOS SDK to 5.21.1

# 1.3.0

* Added getLastRunEndState() method to retrieve an enum indicating a crash or clean exit on the previous run of the app.
* Export the expected Embrace Android SDK version as a gradle property.
* Fix for some dart errors not showing on iOS when reported through logDartError().
* Updated Embrace Android SDK to 5.21.0
* Updated Embrace iOS SDK to 5.21.0

# 1.2.1

* Make the internal dependencies between Embrace packages fixed.
* Updated Embrace Android SDK to 5.18.0

# 1.2.0

* Added a method to manually log push notifications
* Updated Embrace Android SDK to 5.17.1
* Updated Embrace iOS SDK to 5.19.2

# 1.1.0

* Updated Embrace Android SDK to 5.16.0
* Updated Embrace iOS SDK to 5.17.1

# 1.0.0

* Added runtime type to error information
* Updated Embrace Android SDK to 5.15.3
* Updated Embrace iOS SDK to 5.17.0

# 0.4.0

* Added the embrace_dio package to automatically capture network requests made with Dio
* Fixed an issue that caused some Android NDK crashes not to be reported
* Fixed an issue that caused the value of the 'allowScreenshot' parameter to be ignored in iOS
* Updated Embrace Android SDK to 5.13.0
* Updated Embrace iOS SDK to 5.16.1

# 0.3.2 

* Flutter exceptions are now taken into account when calculating the percentage of error-free sessions.
* Updated Embrace Android SDK to 5.12.0
* Updated Embrace iOS SDK to 5.15.0

# 0.3.1 

* Updated Embrace Android SDK to 5.10.0
* Updated Embrace iOS SDK to 5.12.4

# 0.3.0

> This is a development version and not intended for general use.
* Added `debugEmbraceOverride` to allow `Embrace.instance` to be mocked for testing.
* Updated Embrace Android SDK to 5.9.0
* Updated Embrace iOS SDK to 5.12.2
    - Fixed an issue in the dSYM upload tool that could cause some uploads to fail

# 0.2.0

> This is a development version and not intended for general use.
* Added session properties to Embrace API
* Added ability to manually end a session
* Added EmbraceHttpClient to automatically log http requests
* Added EmbraceNavigatorObserver to automatically log views when routes are pushed and popped
* Added example for capturing errors from isolates
* Fixed compatibility issues with older versions of Flutter
* Updated Embrace Android SDK to 5.8.0
* Updated Embrace iOS SDK to 5.12.0


# 0.1.0

> Initial release of the Embrace SDK for Flutter. This is a development version and not intended for general use.
- This release introduces support for the following features:
    * Native crash reporting with symbolication
    * Breadcrumbs API
    * Error and warning logs
    * Exception logs
    * User ID
    * Moments
    * Manual network logging
    * Manual view logging
    * User personas
