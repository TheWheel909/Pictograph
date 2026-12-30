
//
//  AppDelegate.swift
//  Pictograph
//
//  Created by Adam Boyd on 2015-10-25.
//  Copyright © 2015 Adam Boyd. All rights reserved.
//

import Foundation
import UIKit

@UIApplicationMain
class AppDelegate: UIResponder, UIApplicationDelegate {

    var window: UIWindow?

    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplicationLaunchOptionsKey: Any]?
    ) -> Bool {

        self.window = UIWindow(frame: UIScreen.main.bounds)

        application.statusBarStyle = UIStatusBarStyle.lightContent

        let navigationController = UINavigationController(
            rootViewController: PictographMainViewController()
        )

        self.window?.rootViewController = navigationController
        self.window?.makeKeyAndVisible()

        UINavigationBar.appearance().isTranslucent = false
        UINavigationBar.appearance().barTintColor = mainAppColor
        UINavigationBar.appearance().tintColor = UIColor.white

        // This sets the font attributes of the titles and back button text.
        UINavigationBar.appearance().titleTextAttributes = [
            NSAttributedStringKey.foregroundColor: UIColor.white
        ]

        if #available(iOS 11.0, *) {
            UINavigationBar.appearance().largeTitleTextAttributes = [
                NSAttributedStringKey.foregroundColor: UIColor.white
            ]
        }

        // Sets the font attributes of the bar button items.
        UIBarButtonItem.appearance().setTitleTextAttributes([
            NSAttributedStringKey.foregroundColor: UIColor.white
        ], for: UIControlState())

        return true
    }

    func applicationWillResignActive(_ application: UIApplication) {
        // Sent when the application is about to move from active to inactive state.
        // This can occur because of temporary interruptions such as phone calls.

        // Blurring view for app switcher.
        self.blurPresentedView()
    }

    func applicationDidEnterBackground(_ application: UIApplication) {
        // Release shared resources and save user data when entering the background.
    }

    func applicationWillEnterForeground(_ application: UIApplication) {
        // Restore the interface when returning to the foreground.
    }

    func applicationDidBecomeActive(_ application: UIApplication) {
        // Unblur the view when returning to the app.
        self.unblurPresentedView()
    }

    func applicationWillTerminate(_ application: UIApplication) {
        // Save the current user before termination.
        PictographDataController.shared.saveCurrentUser()
    }
}
