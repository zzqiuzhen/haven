import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    // 锁屏小组件深链桥（echoshelf://play）
    if let deepLinkRegistrar = engineBridge.pluginRegistry.registrar(forPlugin: "EchoShelfDeepLink") {
      EchoShelfDeepLink.register(with: deepLinkRegistrar)
    }
  }
}
