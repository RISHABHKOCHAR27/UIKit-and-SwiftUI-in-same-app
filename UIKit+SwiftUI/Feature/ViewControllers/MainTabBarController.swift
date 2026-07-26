//
//  MainTabBarController.swift
//  UIKit+SwiftUI
//
//  Created by Goku on 25/07/26.
//

import Foundation
import UIKit
import SwiftUI

    //Tab 1 - UIKit, tab2 - SwiftUI.

class MainTabBarController: UITabBarController {
    override func viewDidLoad() {
        super.viewDidLoad()
        
        //tab 1 - UIKit notes list inside nav controller
        let listVC = NoteslistVC()
        let nav = UINavigationController(rootViewController: listVC)
        nav.tabBarItem = UITabBarItem(title: "Notes", image: UIImage(systemName: "note.text"), selectedImage: UIImage(systemName: "doc.text.fill"))
        
        //tab 2 - SwiftUI settings inside UIKit.
        let settings = UIHostingController(rootView: SettingsView())
        settings.tabBarItem = UITabBarItem(title: "Settings", image: UIImage(systemName: "gearshape"), selectedImage: UIImage(systemName: "gearshape.fill"))
        
        viewControllers = [nav, settings]
    }
}
