
import UIKit
import SwiftUI

@available(iOS 15.0, *)
class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?

    func scene(
        _ scene: UIScene,
        willConnectTo session: UISceneSession,
        options connectionOptions: UIScene.ConnectionOptions
    ) {

        guard let windowScene = scene as? UIWindowScene else { return }
        print("SceneDelegate: willConnectTo called with windowScene = \(windowScene)")

        let window = UIWindow(windowScene: windowScene)
        window.backgroundColor = .systemBackground

        let contentView = MainTabView()

        window.rootViewController = UIHostingController(rootView: contentView)
        self.window = window
        window.makeKeyAndVisible()
        print("SceneDelegate: window made key and visible")
    }
}
