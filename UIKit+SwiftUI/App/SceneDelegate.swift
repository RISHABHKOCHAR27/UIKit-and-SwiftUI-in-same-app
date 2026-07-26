//
//  SceneDelegate.swift
//  UIKit+SwiftUI
//
//  Created by Goku on 25/07/26.
//

/*
 SceneDelegate manages the scene (window) of the app.
 Responsible for the user interface.
 
 Cycle:
 App launches > AppDelegate > SceneDelegate > Window > RootViewController >
 
 Note - There can be multiple SceneDelegates but only 1 AppDelegate for an app.
 */

//First launch - SwiftUI onboarding flow (hosted in UIKit)
//Second launch - UIKit tab bar (main app).

import UIKit
import SwiftUI

class SceneDelegate: UIResponder, UIWindowSceneDelegate {
    var window: UIWindow?
    private let onboardingKey = "hasCompletedOnboarding"
    
    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        guard let windowScene = (scene as? UIWindowScene) else { return }
        let window = UIWindow(windowScene: windowScene)
        self.window = window
        
        if UserDefaults.standard.bool(forKey: onboardingKey) {
            window.rootViewController = makeMainInterface()
        } else {
            window.rootViewController = makeOnboarding()
        }
        window.makeKeyAndVisible()
    }
    
    private func makeMainInterface() -> UIViewController { //UIKit foundation for the whole app.
        MainTabBarController()
    }
    
    private func makeOnboarding() -> UIViewController { //SwiftUI onboarding wrapped in a UIHostingController so UIKit can show it.
        let onboarding = OnboardingView { [weak self] in //onboardingView is a SwiftUI view.
            guard let self else {return}
            UserDefaults.standard.set(true, forKey: self.onboardingKey)
            //swap the root from onboarding to main app w animation
            self.switchRoot(to: self.makeMainInterface())
        }
        //SwiftUI uses View and UIKit uses UIViewController, to run the view in rootViewController which accepts only UIViewController - UIHostingController comes in play.
        //UIHostingController wraps a UIView inside UIViewController.
        return UIHostingController(rootView: onboarding)
    }
    
    private func switchRoot(to vc: UIViewController) {
        guard let window else {return}
        window.rootViewController = vc
        UIView.transition(with: window, duration: 0.3, options: .transitionCrossDissolve, animations: nil, completion: nil)
    }
}
