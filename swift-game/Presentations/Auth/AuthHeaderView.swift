//
//  AuthHeaderView.swift
//  swift-game
//
//  Created by Олег Дмитриев on 01.12.2026.
//

import SwiftUI

struct AuthHeaderView: View {
    @State var vm: AuthViewModel
    @State private var show = false
    let isActive: Bool = true
    
    var icon: String
    var supTitle: String
    var title: String
    var descr: String

    var body: some View {
        VStack(spacing: 24) {
            HStack(spacing: 8) {
                Rectangle()
                    .frame(width: 68, height: 68)
                    .foregroundStyle(.appPrimary.opacity(0.15))
                    .clipShape(RoundedRectangle(cornerRadius: AppConstants.Layout.brsIcons))
                    .overlay {
                        Image(icon)
                            .resizable()
                            .renderingMode(.template)
                            .scaledToFit()
                            .foregroundStyle(.appPrimary)
                            .frame(width: 32, height: 32)
                    }
                
                Spacer()
                
                Text("шаг \(vm.step.rawValue) из 2")
                    .label()
                    .padding(.vertical, 6)
                    .padding(.horizontal, 12)
                    .background(.appGray.opacity(0.1))
                    .clipShape(RoundedRectangle(cornerRadius: AppConstants.Layout.brsCategory))
            }

            VStack(spacing: 8) {
                Text(supTitle)
                    .label(width: .infinity)
                    .offset(y: show ? 0 : 20)
                    .opacity(show ? 1 : 0)
                    .animation(.easeOut(duration: 0.5).delay(0.25), value: show)
                
                Text(title)
                    .title(width: .infinity)
                    .offset(y: show ? 0 : 20)
                    .opacity(show ? 1 : 0)
                    .animation(.easeOut(duration: 0.5).delay(0.45), value: show)
                
                Text(descr)
                    .descr(width: .infinity)
                    .offset(y: show ? 0 : 20)
                    .opacity(show ? 1 : 0)
                    .animation(.easeOut(duration: 0.5).delay(0.65), value: show)
            }
        }
        .onAppear { if isActive { show = true } }
        .onChange(of: isActive) { _, active in if active { show = true }}
    }
}
