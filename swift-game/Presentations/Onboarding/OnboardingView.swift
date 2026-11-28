//
//  OnboardingView.swift
//  swift-game
//
//  Created by Олег Дмитриев on 28.11.2026.
//

import SwiftUI

struct OnboardingView: View {
    var vm = OnboardingViewModel()
    
    private var screenWidth: CGFloat {
        (UIApplication.shared.connectedScenes.first as? UIWindowScene)?
            .screen.bounds.width ?? 0
    }
    
    var body: some View {
        VStack {
            VStack {
                HStack {
                    Text("Logotype")

                    Button {
                        //
                    } label: {
                        Text("next")
                    }

                }
                
                ZStack {
                    Text("image")
                }
                .frame(width: screenWidth - AppConstants.Layout.offsetPage * 2, height: screenWidth - AppConstants.Layout.offsetPage * 2)
                .background(Color.appPrimary)
                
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
