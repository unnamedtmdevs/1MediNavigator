//
//  _Medi_NavigatorApp.swift
//  1Medi Navigator
//
//  Created by Simon Bakhanets on 04.12.2025.
//

import SwiftUI

@main
struct _Medi_NavigatorApp: App {
    
    init() {
        // Инициализируем AppsFlyer при запуске приложения
        _ = AppsFlyerManager.shared
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
