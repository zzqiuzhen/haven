import Flutter
import UIKit

/// 深链桥：echoshelf://play
///
/// 锁屏小组件被点击时，iOS 用 echoshelf://play 打开 App。
/// 冷启动的 URL 先缓存在 pending，等 Dart 侧调用 getInitialLink 取走；
/// 热启动（App 已在后台）直接通过 MethodChannel 推给 Dart。
final class EchoShelfDeepLink: NSObject, FlutterPlugin, UIApplicationDelegate {
  private static var pending: String?
  private static var channel: FlutterMethodChannel?

  static func register(with registrar: FlutterPluginRegistrar) {
    let ch = FlutterMethodChannel(name: "echoshelf/deeplink", binaryMessenger: registrar.messenger())
    channel = ch
    let instance = EchoShelfDeepLink()
    registrar.addMethodCallDelegate(instance, channel: ch)
    _ = registrar.addApplicationDelegate(instance)
  }

  func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    switch call.method {
    case "getInitialLink":
      result(EchoShelfDeepLink.pending)
      EchoShelfDeepLink.pending = nil
    default:
      result(FlutterMethodNotImplemented)
    }
  }

  /// 收到 URL：引擎已就绪就直接推，否则缓存
  static func handle(_ url: URL) {
    guard url.scheme?.lowercased() == "echoshelf" else { return }
    let s = url.absoluteString
    if let ch = channel {
      ch.invokeMethod("link", arguments: s)
    } else {
      pending = s
    }
  }

  // MARK: - UIApplicationDelegate

  func application(
    _ app: UIApplication,
    open url: URL,
    options: [UIApplication.OpenURLOptionsKey: Any] = [:]
  ) -> Bool {
    EchoShelfDeepLink.handle(url)
    return true
  }
}
