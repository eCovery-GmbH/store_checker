import FlutterMacOS
import Foundation
import Security

/// Reports the distribution channel the running app was installed from.
public class StoreCheckerPlugin: NSObject, FlutterPlugin {
  public static func register(with registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(
      name: "store_checker",
      binaryMessenger: registrar.messenger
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

    if Bundle.main.isTestFlight {
      result("TestFlight")
    } else if Bundle.main.isAppStore {
      result("AppStore")
    } else {
      // Result is unknown
      result("")
    }
  }
}

extension Bundle {

  /// Returns whether the bundle was installed through the App Store by checking for the presence of a _MASReceipt folder within the app's package contents.
  /// This method is based on the fact that apps downloaded from the Mac App Store contain a receipt file in a folder named _MASReceipt within their package contents.
  /// This receipt serves as proof of purchase and is used by the system to validate the app.
  fileprivate var isAppStore: Bool {
    guard let receiptURL = appStoreReceiptURL else {
      return false
    }

    return FileManager.default.fileExists(atPath: receiptURL.path)
  }

  /// Returns whether the bundle was signed for TestFlight beta distribution by checking
  /// the existence of a specific extension (marker OID) on the code signing certificate.
  ///
  /// This routine is inspired by the source code from ProcInfo, the underlying library
  /// of the WhatsYourSign code signature checking tool developed by Objective-See. Initially,
  /// it checked the common name but was changed to an extension check to make it more
  /// future-proof.
  ///
  /// For more information, see the following references:
  /// - https://github.com/objective-see/ProcInfo/blob/master/procInfo/Signing.m#L184-L247
  /// - https://gist.github.com/lukaskubanek/cbfcab29c0c93e0e9e0a16ab09586996#gistcomment-3993808
  fileprivate var isTestFlight: Bool {
    var code: SecStaticCode?
    var status = SecStaticCodeCreateWithPath(bundleURL as CFURL, [], &code)

    guard status == noErr, let code else { return false }

    var requirement: SecRequirement?
    status = SecRequirementCreateWithString(
      "anchor apple generic and certificate leaf[field.1.2.840.113635.100.6.1.25.1]" as CFString,
      [],  // default
      &requirement
    )

    guard status == noErr, let requirement else { return false }

    status = SecStaticCodeCheckValidity(
      code,
      [],  // default
      requirement
    )

    return status == errSecSuccess
  }
}
