//
//  AuthViewModel.swift
//  swift-game
//
//  Created by Олег Дмитриев on 29.11.2026.
//

import SwiftUI

enum AuthStep: Int {
    case profile = 1
    case level = 2
}

enum DevLevel: String, CaseIterable, Identifiable {
    case junior, middle, senior
    var id: String { rawValue }
}

@Observable
final class AuthViewModel {
    var step: AuthStep = .profile
    var selectedLevel: DevLevel? = nil
    
    var userName: String = "Oleg"
    var userEmail: String = "webdmitriev@gmail.com"
    var userPassword: String = "12345678"
    
    var showTerms: Bool = false

    var isUserPasswordError: Bool {
        !userPassword.isEmpty && userPassword.count < 8
    }
    
    var isEmailValid: Bool {
        let pattern = #"^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$"#
        return userEmail.range(of: pattern, options: .regularExpression) != nil
    }

    var isProfileStepValid: Bool {
        !userName.trimmingCharacters(in: .whitespaces).isEmpty && isEmailValid && userPassword.count >= 8
    }
    
    var canContinue: Bool {
        switch step {
        case .profile: isProfileStepValid
        case .level: selectedLevel != nil
        }
    }
    
    func continueTapped() {
        switch step {
        case .profile: withAnimation(.easeInOut(duration: 0.3)) { step = .level }
        case .level: finishAuth()
        }
    }
    
    private func finishAuth() {
        // сохранить профиль, перейти на main
    }
}
