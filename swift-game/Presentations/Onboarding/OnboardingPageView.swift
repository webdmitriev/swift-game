//
//  OnboardingPageView.swift
//  swift-game
//
//  Created by Олег Дмитриев on 29.11.2026.
//

import SwiftUI

struct OnboardingPageView: View {
    let item: Onboarding
    
    @State private var isExpanded = false
    
    var body: some View {
        VStack(spacing: 24) {
            SquareOnboardView(image: item.icon, bg: item.thumbnailColor, xp: item.energy)
            
            VStack(spacing: 12) {
                Text(item.supTitle)
                    .label(width: .infinity)
                    .offset(y: isExpanded ? 0 : 20)
                    .opacity(isExpanded ? 1 : 0)
                
                Text(item.title)
                    .title(width: .infinity)
                    .offset(y: isExpanded ? 0 : 20)
                    .opacity(isExpanded ? 1 : 0)
                
                Text(item.descr)
                    .descr(width: .infinity)
                    .offset(y: isExpanded ? 0 : 20)
                    .opacity(isExpanded ? 1 : 0)
                
                HStack(spacing: 12) {
                    ForEach(item.categories, id: \.self) { category in
                        Text(category)
                            .category()
                    }
                    Spacer()
                }
                .offset(y: isExpanded ? 0 : 20)
                .opacity(isExpanded ? 1 : 0)
            }
            .padding(.horizontal, AppConstants.Layout.offsetPage)
            .onAppear {
                withAnimation(.easeInOut(duration: 1.0), completionCriteria: .logicallyComplete) {
                    isExpanded.toggle()
                } completion: {
                    print("Анимация завершена")
                }
            }
        }
    }
}
