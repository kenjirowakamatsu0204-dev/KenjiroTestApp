//
//  KenjiroTestAppApp.swift
//  KenjiroTestApp
//
//  Created by Kenjiro Wakamatsu on 2026/03/09.
//

import SwiftUI
import UIKit

@main
struct KenjiroTestAppApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .onOpenURL(perform: handleURL)
        }
    }
    
    /// Pendoのペアリング用URLスキームを受け取ったときにAppDelegateに委譲
    func handleURL(_ url: URL) {
        _ = appDelegate.application(UIApplication.shared, open: url, options: [:])
    }
}
