//
//  RootView.swift
//  swift-game
//
//  Created by Олег Дмитриев on 28.11.2026.
//

import SwiftUI

enum AppScreen {
    case onboarding
    case auth
    case main
}

struct AppRootView: View {
    @AppStorage("hasOnboarding") private var hasOnboarding = false
    @State private var currentScreen: AppScreen = .onboarding
    
    var body: some View {
        Group {
            switch currentScreen {
            case .onboarding:
                OnboardingView(onFinish: completeOnboarding)
                    .transition(.opacity)

            case .auth:
                AuthView()

            case .main:
                HomeView()

            }
        }
        .onAppear {
            if hasOnboarding {
                currentScreen = .auth
            }
        }
    }
    
    private func completeOnboarding() {
        self.hasOnboarding = true
        withAnimation(.easeInOut(duration: 0.3)) {
            currentScreen = .auth
        }
    }
}
