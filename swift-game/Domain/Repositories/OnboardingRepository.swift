//
//  OnboardingRepository.swift
//  swift-game
//
//  Created by Олег Дмитриев on 28.11.2026.
//

import Foundation


protocol OnboardingRepository {
    func fetchOnboarding() async throws -> [Onboarding]
}
