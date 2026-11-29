//
//  OnboardingView.swift
//  swift-game
//
//  Created by Олег Дмитриев on 28.11.2026.
//

import SwiftUI

struct OnboardingView: View {
    @State private var vm = OnboardingViewModel()
    @State private var currentPage = 0
    
    var onFinish: () -> Void = {}
    
    private var isLastPage: Bool {
        currentPage == vm.onboardings.count - 1
    }
    
    var body: some View {
        VStack {
            VStack(spacing: 18) {
                HeaderView(screenIsDone: onFinish)
                
                TabView(selection: $currentPage) {
                    ForEach(Array(vm.onboardings.enumerated()), id: \.offset) { index, item in
                        OnboardingPageView(item: item, isActive: currentPage == index)
                            .tag(index)
                    }
                }
                .tabViewStyle(.page(indexDisplayMode: .never))
                
                Spacer()
                
                VStack(spacing: 18) {
                    HStack(spacing: 8) {
                        ForEach(0..<self.vm.onboardings.count, id: \.self) { index in
                            Rectangle()
                                .frame(width: index == currentPage ? 22 : 8, height: 8)
                                .foregroundStyle(index == currentPage ? .appPrimary : .appPrimary.opacity(0.25))
                                .clipShape(RoundedRectangle(cornerRadius: .infinity))
                        }
                    }
                    .animation(.easeInOut(duration: 0.25), value: currentPage)
                    
                    Button {
                        if isLastPage {
                            onFinish()
                        } else {
                            withAnimation { currentPage += 1 }
                        }
                    } label: {
                        HStack(spacing: 12) {
                            Text(isLastPage ? "Начать" : "Далее")
                            
                            if !isLastPage {
                                Image(systemName: "chevron.right")
                            }
                        }
                    }
                    .buttonStyle(AppButtonStyle())
                }
                .padding(.horizontal, AppConstants.Layout.offsetPage)
            }
        }
        .background(.appBg)
        .task {
            await self.vm.loadOnboardingItems()
        }
    }
}
