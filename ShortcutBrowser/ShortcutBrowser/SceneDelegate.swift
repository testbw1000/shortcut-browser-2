import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession,
               options connectionOptions: UIScene.ConnectionOptions) {
        guard let windowScene = scene as? UIWindowScene else { return }

        let window = UIWindow(windowScene: windowScene)
        window.backgroundColor = .black

        let root: UIViewController
        if let home = Storage.homeURL {
            root = WebViewController(homeURL: home)
        } else {
            root = OnboardingViewController()
        }

        window.rootViewController = root
        self.window = window
        window.makeKeyAndVisible()
    }

    func sceneWillResignActive(_ scene: UIScene) {
        NotificationCenter.default.post(name: .saveWebState, object: nil)
    }

    func sceneDidEnterBackground(_ scene: UIScene) {
        NotificationCenter.default.post(name: .saveWebState, object: nil)
    }
}

extension Notification.Name {
    static let saveWebState = Notification.Name("saveWebState")
}
