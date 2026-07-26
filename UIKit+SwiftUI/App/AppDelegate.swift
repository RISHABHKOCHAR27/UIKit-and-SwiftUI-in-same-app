//
//  AppDelegate.swift
//  UIKit+SwiftUI
//
//  Created by Goku on 25/07/26.
//

/*
 AppDelegate manages the app itself.
 When the app launches, iOS first creates AppDelegate.
 Responsibilities:
 1. App launch.
 2. App life cycle.
 3. PN.
 4. Background tasks.
 5. Scene configuration.
 */

import UIKit

@main
class AppDelegate: UIResponder, UIApplicationDelegate {
    //UIResponder is the base class for objects that can respond to an event from the system
    
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil) -> Bool {
        return true
    }
    
    func application(_ application: UIApplication, configurationForConnecting connectingSceneSession: UISceneSession, options: UIScene.ConnectionOptions) -> UISceneConfiguration {
        let config = UISceneConfiguration(name: "Default Configuration", sessionRole: connectingSceneSession.role)
        //since no storyboard, we set the delegate class in code.
        config.delegateClass = SceneDelegate.self
        return config
    }
}
