//
//  OnboardingView.swift
//  1Medi Navigator
//
//  Created by Simon Bakhanets on 04.12.2025.
//

import SwiftUI

struct OnboardingView: View {
    @AppStorage("hasCompletedOnboarding_7268") private var hasCompletedOnboarding = false
    @State private var currentPage = 0
    
    private let pages: [OnboardingPage] = [
        OnboardingPage(
            title: "Welcome to MediNavigator",
            description: "Your personal health companion for symptom analysis, medication tracking, and medical information.",
            systemImage: "heart.text.square.fill",
            color: AppTheme.accentBlue
        ),
        OnboardingPage(
            title: "Symptom Checker",
            description: "Analyze your symptoms and receive insights about possible conditions with personalized self-care tips.",
            systemImage: "stethoscope",
            color: AppTheme.accentBlue
        ),
        OnboardingPage(
            title: "Medication Reminders",
            description: "Never miss a dose! Set up reminders for all your medications and track your daily health routine.",
            systemImage: "pills.fill",
            color: AppTheme.accentBlue
        ),
        OnboardingPage(
            title: "Health Resources",
            description: "Access FAQs, emergency contacts, and medical information whenever you need it.",
            systemImage: "book.fill",
            color: AppTheme.accentBlue
        )
    ]
    
    var body: some View {
        ZStack {
            AppTheme.backgroundDark
                .ignoresSafeArea()
            
            VStack(spacing: 0) {
                TabView(selection: $currentPage) {
                    ForEach(0..<pages.count, id: \.self) { index in
                        OnboardingPageView(page: pages[index])
                            .tag(index)
                    }
                }
                .tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
                
                // Page indicator
                HStack(spacing: 8) {
                    ForEach(0..<pages.count, id: \.self) { index in
                        Circle()
                            .fill(currentPage == index ? AppTheme.accentBlue : Color.white.opacity(0.3))
                            .frame(width: 8, height: 8)
                    }
                }
                .padding(.bottom, 30)
                
                // Action buttons
                VStack(spacing: 16) {
                    if currentPage == pages.count - 1 {
                        Button(action: completeOnboarding) {
                            Text("Get Started")
                                .font(.system(size: 18))
                                .fontWeight(.semibold)
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .frame(height: 56)
                                .background(AppTheme.accentBlue)
                                .cornerRadius(16)
                        }
                    } else {
                        Button(action: nextPage) {
                            Text("Continue")
                                .font(.system(size: 18))
                                .fontWeight(.semibold)
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .frame(height: 56)
                                .background(AppTheme.accentBlue)
                                .cornerRadius(16)
                        }
                        
                        Button(action: completeOnboarding) {
                            Text("Skip")
                                .font(.system(size: 16))
                                .foregroundColor(.white.opacity(0.7))
                        }
                    }
                }
                .padding(.horizontal, 32)
                .padding(.bottom, 40)
            }
        }
    }
    
    private func nextPage() {
        withAnimation {
            currentPage += 1
        }
    }
    
    private func completeOnboarding() {
        withAnimation {
            hasCompletedOnboarding = true
        }
    }
}

struct OnboardingPage {
    let title: String
    let description: String
    let systemImage: String
    let color: Color
}

struct OnboardingPageView: View {
    let page: OnboardingPage
    
    var body: some View {
        VStack(spacing: 40) {
            Spacer()
            
            Image(systemName: page.systemImage)
                .font(.system(size: 120))
                .foregroundColor(page.color)
            
            VStack(spacing: 16) {
                Text(page.title)
                    .font(.system(size: 28))
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)
                
                Text(page.description)
                    .font(.system(size: 17))
                    .foregroundColor(.white.opacity(0.8))
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 32)
            }
            
            Spacer()
        }
    }
}

