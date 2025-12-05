//
//  ContentView.swift
//  1Medi Navigator
//
//  Created by Simon Bakhanets on 04.12.2025.
//

import SwiftUI

struct ContentView: View {
    @AppStorage("hasCompletedOnboarding_7268") private var hasCompletedOnboarding = false
    @StateObject private var appViewModel = AppViewModel()
    
    var body: some View {
        ZStack {
            if appViewModel.isCheckingAttribution {
                // Показываем загрузку пока проверяем атрибуцию
                LoadingView()
            } else if appViewModel.shouldShowWebView, let campaignURL = appViewModel.campaignURL {
                // Неорганическая установка - показываем WebView
                CampaignWebView(campaignURL: campaignURL)
            } else {
                // Органическая установка - показываем обычное приложение
                Group {
                    if hasCompletedOnboarding {
                        MainTabView()
                    } else {
                        OnboardingView()
                    }
                }
            }
        }
    }
}

struct LoadingView: View {
    var body: some View {
        ZStack {
            AppTheme.backgroundDark
                .ignoresSafeArea()
            
            VStack(spacing: 20) {
                ProgressView()
                    .progressViewStyle(CircularProgressViewStyle(tint: AppTheme.accentBlue))
                    .scaleEffect(1.5)
                
                Text("MediNavigator")
                    .font(.system(size: 24))
                    .fontWeight(.bold)
                    .foregroundColor(.white)
            }
        }
    }
}

#Preview {
    ContentView()
}
