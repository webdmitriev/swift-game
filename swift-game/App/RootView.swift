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
    @State private var currentScreen: AppScreen = .onboarding
    
    var body: some View {
        Group {
            switch currentScreen {
            case .onboarding:
                OnboardingView()
            case .auth:
                AuthView()
            case .main:
                HomeView()
            }
        }
    }
}
