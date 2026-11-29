//
//  OnboardingPageView.swift
//  swift-game
//
//  Created by Олег Дмитриев on 29.11.2026.
//

import SwiftUI

struct OnboardingPageView: View {
    let item: Onboarding
    let isActive: Bool
    
    @State private var show = false
    
    var body: some View {
        VStack(spacing: 24) {
            SquareOnboardView(image: item.icon, bg: item.thumbnailColor, xp: item.energy)
            
            VStack(spacing: 12) {
                Text(item.supTitle)
                    .label(width: .infinity)
                    .offset(y: show ? 0 : 20)
                    .opacity(show ? 1 : 0)
                    .animation(.easeOut(duration: 0.5).delay(0.15), value: show)
                
                Text(item.title)
                    .title(width: .infinity)
                    .offset(y: show ? 0 : 20)
                    .opacity(show ? 1 : 0)
                    .animation(.easeOut(duration: 0.5).delay(0.25), value: show)
                
                Text(item.descr)
                    .descr(width: .infinity)
                    .offset(y: show ? 0 : 20)
                    .opacity(show ? 1 : 0)
                    .animation(.easeOut(duration: 0.5).delay(0.35), value: show)
                
                HStack(spacing: 12) {
                    ForEach(item.categories, id: \.self) { category in
                        Text(category)
                            .category()
                    }
                    Spacer()
                }
                .offset(y: show ? 0 : 20)
                .opacity(show ? 1 : 0)
                .animation(.easeOut(duration: 0.5).delay(0.45), value: show)
            }
            .padding(.horizontal, AppConstants.Layout.offsetPage)
            .onAppear { if isActive { show = true } }
            .onChange(of: isActive) { _, active in if active { show = true }
            }
        }
    }
}
