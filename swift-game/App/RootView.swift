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
    case home
}

struct AppRootView: View {
    @State private var currentScreen: AppScreen = .onboarding
    @State private var lastScreenBeforeOffline: AppScreen? = nil
    
    var body: some View {
        Group {
            switch currentScreen {
            case .onboarding:
                OnboardingView()
            case .auth:
                AuthView()
            case .home:
                HomeView()
            }
        }
    }
}
