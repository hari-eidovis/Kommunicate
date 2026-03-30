//
//  AppDelegate.swift
//  Kommunicate
//
//  Created by Hari's Mac on 30.03.2026.
//

import UIKit
import Kommunicate
import UserNotifications

class AppDelegate: NSObject, UIApplicationDelegate, UNUserNotificationCenterDelegate {

    func application(
        _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]? = nil
    ) -> Bool {
        Kommunicate.setup(applicationId: KommunicateConfig.appId)
        Kommunicate.defaultConfiguration.hideFaqButtonInConversationList = true
        Kommunicate.defaultConfiguration.hideFaqButtonInConversationView = true
        UNUserNotificationCenter.current().delegate = self
        return true
    }
}
