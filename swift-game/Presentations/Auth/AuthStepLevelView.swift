//
//  AuthStepLevelView.swift
//  swift-game
//
//  Created by Олег Дмитриев on 29.11.2026.
//

import SwiftUI

struct AuthStepLevelView: View {
    @State var vm: AuthViewModel
    @State private var show = false
    
    let isActive: Bool = true
    
    var body: some View {
        VStack(spacing: 24) {
            HStack(spacing: 8) {
                Rectangle()
                    .frame(width: 68, height: 68)
                    .foregroundStyle(.appPrimary.opacity(0.15))
                    .clipShape(RoundedRectangle(cornerRadius: AppConstants.Layout.brsIcons))
                    .overlay {
                        Image("icon-user")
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
                Text("Настроим программу")
                    .label(width: .infinity)
                    .offset(y: show ? 0 : 20)
                    .opacity(show ? 1 : 0)
                    .animation(.easeOut(duration: 0.5).delay(0.25), value: show)

                Text("Какой у тебя грейд?")
                    .title(width: .infinity)
                    .offset(y: show ? 0 : 20)
                    .opacity(show ? 1 : 0)
                    .animation(.easeOut(duration: 0.5).delay(0.45), value: show)

                Text("Это повлияет на сложность вопросов. Уроввень можно изменить позже.")
                    .descr(width: .infinity)
                    .offset(y: show ? 0 : 20)
                    .opacity(show ? 1 : 0)
                    .animation(.easeOut(duration: 0.5).delay(0.65), value: show)
            }
            
            Spacer()
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.appBg)
        .padding(.horizontal, AppConstants.Layout.offsetPage)
        .onAppear { if isActive { show = true } }
        .onChange(of: isActive) { _, active in if active { show = true }}
    }
}
