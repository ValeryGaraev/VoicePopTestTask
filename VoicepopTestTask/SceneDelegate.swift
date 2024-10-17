//
//  SceneDelegate.swift
//  VoicepopTestTask
//
//  Created by Valery Garaev on 13.10.2024.
//

import UIKit

final class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    var window: UIWindow?

    func scene(
        _ scene: UIScene,
        willConnectTo session: UISceneSession,
        options connectionOptions: UIScene.ConnectionOptions
    ) {
        guard let windowScene = (scene as? UIWindowScene) else { return }

        window = UIWindow(windowScene: windowScene)
        window?.rootViewController = try? PhotosBuilder().build()
        window?.makeKeyAndVisible()
    }
}
