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
            VStack(spacing: 18) {
                HeaderView()
                
                SquareOnboardView()
                
                VStack(spacing: 12) {
                    Text("Учись по 10 минут")
                        .label(width: .infinity)
                    
                    Text("Собеседование больше не пугает")
                        .title(width: .infinity)

                    Text("Короткие уроки по Swift, iOS и архитектуре. Только то, что действительно спрашивают.")
                        .descr(width: .infinity)
                }
                .frame(maxWidth: .infinity)
                .padding(.horizontal, AppConstants.Layout.offsetPage)
                
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 12) {
                        Text("Swift")
                            .category()

                        Text("UIKit")
                            .category()

                        Text("Concurrency")
                            .category()
                        
                        Spacer()
                    }
                    .padding(.horizontal,AppConstants.Layout.offsetPage)
                }
                
                Spacer()
                
                VStack(spacing: 12) {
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
                }
            }
        }
        .task {
            await self.vm.loadOnboardingItems()
        }
    }
}
