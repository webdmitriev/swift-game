//
//  OnboardingView.swift
//  swift-game
//
//  Created by Олег Дмитриев on 28.11.2026.
//

import SwiftUI

struct OnboardingView: View {
    let vm = OnboardingViewModel()
    
    var body: some View {
        VStack {
            ForEach(self.vm.onboardings) { item in
                Text("\(item.title)")
            }
        }
        .task {
            await self.vm.loadOnboardingItems()
        }
    }
}
