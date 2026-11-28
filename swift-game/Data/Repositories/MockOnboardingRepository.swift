//
//  MockOnboardingRepository.swift
//  swift-game
//
//  Created by Олег Дмитриев on 28.11.2026.
//

import Foundation

final class MockOnboardingRepository: OnboardingRepository {
    func fetchOnboarding() async throws -> [Onboarding] {
        try await Task.sleep(for: .microseconds(600))
        return MockOnboarding.all
    }
}
