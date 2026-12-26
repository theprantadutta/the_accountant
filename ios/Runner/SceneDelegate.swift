import Flutter
import UIKit

class SceneDelegate: FlutterSceneDelegate {
  override func scene(
    _ scene: UIScene, willConnectTo session: UISceneSession,
    options connectionOptions: UIScene.ConnectionOptions
  ) {
    super.scene(scene, willConnectTo: session, options: connectionOptions)
    if let window = window {
      // On screen first, or its bounds and light or dark mode are not known.
      window.makeKeyAndVisible()
      AlpineSplash.attach(to: window)
    }
  }
}
