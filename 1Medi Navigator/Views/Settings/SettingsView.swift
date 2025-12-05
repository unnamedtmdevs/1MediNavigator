//
//  SettingsView.swift
//  1Medi Navigator
//
//  Created by Simon Bakhanets on 04.12.2025.
//

import SwiftUI

struct SettingsView: View {
    @AppStorage("hasCompletedOnboarding_7268") private var hasCompletedOnboarding = true
    @State private var showDeleteAlert = false
    
    var body: some View {
        ZStack {
            AppTheme.backgroundDark
                .ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 0) {
                    // Header
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Settings")
                            .font(.system(size: 32))
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                    
                    // Settings sections
                    VStack(spacing: 16) {
                        // App Info
                        SettingsSection(title: "App Information") {
                            SettingsRow(
                                icon: "info.circle.fill",
                                title: "Version",
                                value: "1.0.0"
                            )
                            
                            SettingsRow(
                                icon: "number.circle.fill",
                                title: "Session ID",
                                value: AppTheme.sessionID
                            )
                            
                            SettingsRow(
                                icon: "heart.text.square.fill",
                                title: "About",
                                value: "MediNavigator"
                            )
                        }
                        
                        // Account
                        SettingsSection(title: "Account") {
                            SettingsButton(
                                icon: "arrow.clockwise.circle.fill",
                                title: "View Onboarding Again",
                                color: AppTheme.accentBlue
                            ) {
                                hasCompletedOnboarding = false
                            }
                            
                            SettingsButton(
                                icon: "trash.circle.fill",
                                title: "Delete All Data",
                                color: .red
                            ) {
                                showDeleteAlert = true
                            }
                        }
                        
                        // Help & Support
                        SettingsSection(title: "Information") {
                            VStack(alignment: .leading, spacing: 12) {
                                Text("Medical Disclaimer")
                                    .font(.system(size: 16))
                                    .fontWeight(.semibold)
                                    .foregroundColor(.white)
                                
                                Text("MediNavigator is designed for informational purposes only. It is not intended to be a substitute for professional medical advice, diagnosis, or treatment. Always seek the advice of your physician or other qualified health provider with any questions you may have regarding a medical condition.")
                                    .font(.system(size: 14))
                                    .foregroundColor(.white.opacity(0.7))
                                    .fixedSize(horizontal: false, vertical: true)
                            }
                            .padding()
                        }
                        
                        // Credits
                        SettingsSection(title: "Credits") {
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Developed with ❤️")
                                    .font(.system(size: 14))
                                    .foregroundColor(.white.opacity(0.8))
                                
                                Text("© 2025 MediNavigator")
                                    .font(.system(size: 12))
                                    .foregroundColor(.white.opacity(0.6))
                            }
                            .frame(maxWidth: .infinity, alignment: .center)
                            .padding()
                        }
                    }
                    .padding()
                }
            }
        }
        .alert(isPresented: $showDeleteAlert) {
            Alert(
                title: Text("Delete All Data"),
                message: Text("This will permanently delete all your medications, settings, and reset the app. This action cannot be undone."),
                primaryButton: .destructive(Text("Delete Everything")) {
                    deleteAllData()
                },
                secondaryButton: .cancel()
            )
        }
    }
    
    private func deleteAllData() {
        // Clear medications
        MedicationService.shared.clearAllMedications()
        
        // Reset onboarding
        hasCompletedOnboarding = false
        
        // Clear any other user defaults if needed
        let domain = Bundle.main.bundleIdentifier!
        UserDefaults.standard.removePersistentDomain(forName: domain)
        UserDefaults.standard.synchronize()
    }
}

struct SettingsSection<Content: View>: View {
    let title: String
    let content: Content
    
    init(title: String, @ViewBuilder content: () -> Content) {
        self.title = title
        self.content = content()
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.system(size: 13))
                .foregroundColor(.white.opacity(0.6))
                .textCase(.uppercase)
                .padding(.horizontal)
            
            VStack(spacing: 0) {
                content
            }
            .background(AppTheme.backgroundLight)
            .cornerRadius(12)
        }
    }
}

struct SettingsRow: View {
    let icon: String
    let title: String
    let value: String
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(AppTheme.accentBlue)
                .frame(width: 24)
            
            Text(title)
                .font(.system(size: 16))
                .foregroundColor(.white)
            
            Spacer()
            
            Text(value)
                .font(.system(size: 15))
                .foregroundColor(.white.opacity(0.6))
        }
        .padding()
    }
}

struct SettingsButton: View {
    let icon: String
    let title: String
    let color: Color
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack {
                Image(systemName: icon)
                    .foregroundColor(color)
                    .frame(width: 24)
                
                Text(title)
                    .font(.system(size: 16))
                    .foregroundColor(.white)
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .font(.system(size: 14))
                    .foregroundColor(.white.opacity(0.3))
            }
            .padding()
        }
    }
}

