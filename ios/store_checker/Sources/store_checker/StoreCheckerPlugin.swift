import Flutter
import Foundation

/// Reports the distribution channel the running app was installed from.
public class StoreCheckerPlugin: NSObject, FlutterPlugin {
  public static func register(with registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(
      name: "store_checker",
      binaryMessenger: registrar.messenger()
    )
    let instance = StoreCheckerPlugin()
    registrar.addMethodCallDelegate(instance, channel: channel)
  }

  // Find the origin of the installed app
  public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    guard call.method == "getSource" else {
      result(FlutterMethodNotImplemented)
      return
    }

    if isRunningInTestFlightEnvironment() {
      // Installed from TestFlight
      result("TestFlight")
    } else if isRunningInAppStoreEnvironment() {
      // Installed from the App Store
      result("AppStore")
    } else {
      // Result is unknown
      result("")
    }
  }

  // Check whether the current app is a TestFlight beta build
  private func isRunningInTestFlightEnvironment() -> Bool {
    if isSimulator() {
      return false
    }
    return isAppStoreReceiptSandbox() && !hasEmbeddedMobileProvision()
  }

  // Check whether the current app is an App Store build
  private func isRunningInAppStoreEnvironment() -> Bool {
    if isSimulator() {
      return false
    }
    return !isAppStoreReceiptSandbox() && !hasEmbeddedMobileProvision()
  }

  // Check whether the app bundle carries an embedded provisioning profile
  private func hasEmbeddedMobileProvision() -> Bool {
    return Bundle.main.path(forResource: "embedded", ofType: "mobileprovision") != nil
  }

  // Check whether the app carries a sandbox (TestFlight) App Store receipt
  private func isAppStoreReceiptSandbox() -> Bool {
    if isSimulator() {
      return false
    }
    return Bundle.main.appStoreReceiptURL?.lastPathComponent == "sandboxReceipt"
  }

  // Check whether the app is running on a simulator
  private func isSimulator() -> Bool {
    #if targetEnvironment(simulator)
      return true
    #else
      return false
    #endif
  }
}
