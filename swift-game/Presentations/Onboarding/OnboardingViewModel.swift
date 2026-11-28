//
//  OnboardingViewModel.swift
//  swift-game
//
//  Created by Олег Дмитриев on 28.11.2026.
//

import SwiftUI

@Observable
final class OnboardingViewModel {
    private let network: OnboardingRepository
    var onboardings: [Onboarding] = []
    
    init(network: OnboardingRepository = MockOnboardingRepository()) {
        self.network = network
    }
    
    func loadOnboardingItems() async {
        self.onboardings = (try? await self.network.fetchOnboarding()) ?? []
    }
}
