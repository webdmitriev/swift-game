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
    
    init(network: OnboardingRepository = MockOnboardingRepository()) {
        self.network = network
    }
    
    var onboardings: [Onboarding] = []
    
    func loadOnboardingItems() async {
        self.onboardings = (try? await network.fetchOnboarding()) ?? []
    }
}
