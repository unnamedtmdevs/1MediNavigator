//
//  MainTabView.swift
//  1Medi Navigator
//
//  Created by Simon Bakhanets on 04.12.2025.
//

import SwiftUI

struct MainTabView: View {
    @State private var selectedTab = 0
    
    var body: some View {
        TabView(selection: $selectedTab) {
            SymptomCheckerView()
                .tabItem {
                    Image(systemName: "stethoscope")
                    Text("Symptoms")
                }
                .tag(0)
            
            MedicationsView()
                .tabItem {
                    Image(systemName: "pills.fill")
                    Text("Medications")
                }
                .tag(1)
            
            FAQView()
                .tabItem {
                    Image(systemName: "questionmark.circle.fill")
                    Text("FAQ")
                }
                .tag(2)
            
            EmergencyView()
                .tabItem {
                    Image(systemName: "phone.fill")
                    Text("Emergency")
                }
                .tag(3)
            
            SettingsView()
                .tabItem {
                    Image(systemName: "gearshape.fill")
                    Text("Settings")
                }
                .tag(4)
        }
        .accentColor(AppTheme.accentBlue)
    }
}

