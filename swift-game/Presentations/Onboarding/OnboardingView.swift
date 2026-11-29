//
//  OnboardingView.swift
//  swift-game
//
//  Created by Олег Дмитриев on 28.11.2026.
//

import SwiftUI

struct OnboardingView: View {
    var vm = OnboardingViewModel()
    
    var body: some View {
        VStack {
            VStack(spacing: 24) {
                HeaderView()
                
                SquareOnboardView()
                
                VStack {
                    Text("text")
                    Text("text")
                    Text("text")
                    HStack {
                        Text("text")
                        Text("text")
                        Text("text")
                    }
                }
                
                HStack {
                    ForEach(0..<self.vm.onboardings.count, id: \.self) { index in
                        Circle()
                            .frame(width: 8)
                            .foregroundStyle(.appPrimary)
                    }
                }
                
                Button {
                    //
                } label: {
                    Text("button")
                }

                Spacer()
            }
        }
        .task {
            await self.vm.loadOnboardingItems()
        }
    }
}
