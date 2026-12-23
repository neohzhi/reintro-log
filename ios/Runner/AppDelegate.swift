import Flutter
import UIKit
import UserNotifications

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    // Lets check-in reminders show even while the app is open.
    UNUserNotificationCenter.current().delegate = self
    Self.excludeUserDataFromBackup()
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
  }

  /// The food journal is sensitive and Android already opts out of backup, so
  /// keep it (the database in Documents, plus Application Support) out of iCloud
  /// and computer backups too. Runs on every launch because a restore can reset
  /// the flag. Exports made with "Back Up All Data" are the person's own copy.
  private static func excludeUserDataFromBackup() {
    var values = URLResourceValues()
    values.isExcludedFromBackup = true
    let folders: [FileManager.SearchPathDirectory] = [
      .documentDirectory, .applicationSupportDirectory,
    ]
    for folder in folders {
      guard
        var url = FileManager.default.urls(for: folder, in: .userDomainMask).first
      else { continue }
      try? FileManager.default.createDirectory(
        at: url,
        withIntermediateDirectories: true
      )
      try? url.setResourceValues(values)
    }
  }
}
