import Flutter
import GameController
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  private var gamepadPlugin: GamepadPlugin?

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "GamepadPlugin") {
      gamepadPlugin = GamepadPlugin(messenger: registrar.messenger())
    }
  }
}

/// Native iOS gamepad bridge for the `com.tyrian/gamepad` MethodChannel —
/// the macOS plugin (`macos/Runner/GamepadPlugin.swift`) on UIKit. Phone
/// controllers (Backbone One, Razer Kishi, MFi) and Bluetooth pads (Xbox,
/// DualShock, DualSense) all arrive as GameController extended gamepads.
/// Kept in this file so the Xcode project needs no new source entry.
final class GamepadPlugin: NSObject {
  private let channel: FlutterMethodChannel

  init(messenger: FlutterBinaryMessenger) {
    channel = FlutterMethodChannel(
      name: "com.tyrian/gamepad", binaryMessenger: messenger)
    super.init()
    channel.setMethodCallHandler { [weak self] call, result in
      self?.handle(call, result: result)
    }
  }

  private func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    guard call.method == "poll" else {
      result(FlutterMethodNotImplemented)
      return
    }

    var controllers: [[String: Any]] = []
    for controller in GCController.controllers() {
      guard let gp = controller.extendedGamepad else { continue }

      // GameController thumbstick Y is +up; the game wants +down.
      var pad: [String: Any] = [
        "lx": Double(gp.leftThumbstick.xAxis.value),
        "ly": Double(-gp.leftThumbstick.yAxis.value),
        "rx": Double(gp.rightThumbstick.xAxis.value),
        "ry": Double(-gp.rightThumbstick.yAxis.value),
        "a": gp.buttonA.isPressed,
        "b": gp.buttonB.isPressed,
        "x": gp.buttonX.isPressed,
        "y": gp.buttonY.isPressed,
        "lb": gp.leftShoulder.isPressed,
        "rb": gp.rightShoulder.isPressed,
        "lt": Double(gp.leftTrigger.value),
        "rt": Double(gp.rightTrigger.value),
        "du": gp.dpad.up.isPressed,
        "dd": gp.dpad.down.isPressed,
        "dl": gp.dpad.left.isPressed,
        "dr": gp.dpad.right.isPressed,
        "start": gp.buttonMenu.isPressed,
        "back": false,
      ]
      if let options = gp.buttonOptions {
        pad["back"] = options.isPressed
      }
      controllers.append(pad)
    }

    result(controllers)
  }
}
