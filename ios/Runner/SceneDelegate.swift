import Flutter
import UIKit

class SceneDelegate: FlutterSceneDelegate {

  /// 冷启动：App 由 URL 直接唤起时，连接选项里带着链接
  override func scene(
    _ scene: UIScene,
    willConnectTo session: UISceneSession,
    options connectionOptions: UIScene.ConnectionOptions
  ) {
    super.scene(scene, willConnectTo: session, options: connectionOptions)
    for ctx in connectionOptions.urlContexts {
      EchoShelfDeepLink.handle(ctx.url)
    }
  }

  /// 热启动：App 在后台时被 URL 唤起
  override func scene(_ scene: UIScene, openURLContexts URLContexts: Set<UIOpenURLContext>) {
    super.scene(scene, openURLContexts: URLContexts)
    for ctx in URLContexts {
      EchoShelfDeepLink.handle(ctx.url)
    }
  }
}
