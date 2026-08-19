import Cocoa
import FlutterMacOS
import XCTest

@testable import store_checker

// This exercises the Swift portion of this plugin's implementation.
//
// See https://developer.apple.com/documentation/xctest for more information about using XCTest.

class RunnerTests: XCTestCase {

  func testGetSourceReportsAnUnknownOrigin() {
    let plugin = StoreCheckerPlugin()

    let call = FlutterMethodCall(methodName: "getSource", arguments: nil)

    let resultExpectation = expectation(description: "result block must be called.")
    plugin.handle(call) { result in
      // The test host is built locally, so it carries neither a Mac App Store
      // receipt nor a TestFlight signature and the origin stays unknown.
      XCTAssertEqual(result as? String, "")
      resultExpectation.fulfill()
    }
    waitForExpectations(timeout: 1)
  }

  func testUnknownMethodIsNotImplemented() {
    let plugin = StoreCheckerPlugin()

    let call = FlutterMethodCall(methodName: "getPlatformVersion", arguments: nil)

    let resultExpectation = expectation(description: "result block must be called.")
    plugin.handle(call) { result in
      XCTAssertTrue(result is NSObject && result as? NSObject === FlutterMethodNotImplemented)
      resultExpectation.fulfill()
    }
    waitForExpectations(timeout: 1)
  }

}
