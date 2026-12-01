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
            AuthHeaderView(vm: vm, icon: "icon-user", supTitle: "Настроим программу", title: "Какой у тебя грейд?",
                           descr: "Это повлияет на сложность вопросов. Уроввень можно изменить позже.")
            
            Spacer()
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.appBg)
        .padding(.horizontal, AppConstants.Layout.offsetPage)
        .onAppear { if isActive { show = true } }
        .onChange(of: isActive) { _, active in if active { show = true }}
    }
}
