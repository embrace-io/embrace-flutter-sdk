import Foundation
import UIKit
import Flutter
import EmbraceIO

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {

    override init() {
        super.init()
        do {
            // Push notification capture isn't part of the default capture services,
            // so it is added explicitly. `withAppId` installs the bundled KSCrash
            // crash reporter by default, so no EmbraceCrash import is needed.
            let captureServices = CaptureServicesOptionsBuilder()
                .addDefaults()
                .addPushNotificationCaptureService(withOptions: .init(captureData: false))
                .build()
            try EmbraceIO.start(
                options: .withAppId(
                    "12345",
                    platform: .flutter,
                    captureServices: captureServices
                )
            )
        } catch let e {
            print("Error starting Embrace \(e.localizedDescription)")
        }
    }

    func didInitializeImplicitFlutterEngine(_ engineBridge: any FlutterImplicitEngineBridge) {
        GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    }
}
