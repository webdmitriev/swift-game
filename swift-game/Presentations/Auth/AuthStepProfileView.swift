//
//  AuthStepProfileView.swift
//  swift-game
//
//  Created by Олег Дмитриев on 29.11.2026.
//

import SwiftUI

struct AuthStepProfileView: View {
    @State var vm: AuthViewModel
    @State private var show = false
    
    let isActive: Bool = true
    
    var body: some View {
        VStack(spacing: 24) {
            AuthHeaderView(vm: vm, icon: "icon-user", supTitle: "Создадим профиль", title: "Как к тебе обращаться?",
                           descr: "Сохраним прогресс и соберём план подготовки.")
            
            VStack(spacing: 12) {
                VStack(spacing: 8) {
                    Text("Имя")
                        .label(width: .infinity, color: AppConstants.Colors.appText)
                    
                    TextField("Ваше имя", text: $vm.userName)
                        .appInput()
                        .keyboardType(.default)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                }
                .offset(y: show ? 0 : 20)
                .opacity(show ? 1 : 0)
                .animation(.easeOut(duration: 0.5).delay(0.75), value: show)
                
                VStack(spacing: 4) {
                    Text("Email")
                        .label(width: .infinity, color: AppConstants.Colors.appText)
                    
                    TextField("Email", text: $vm.userEmail)
                        .appInput()
                        .keyboardType(.emailAddress)
                        .textInputAutocapitalization(.words)
                        .autocorrectionDisabled()
                }
                .opacity(show ? 1 : 0)
                .animation(.easeOut(duration: 0.5).delay(0.95), value: show)
                
                VStack(spacing: 4) {
                    Text("Пароль")
                        .label(width: .infinity, color: AppConstants.Colors.appText)
                    
                    SecureField("Не менее 8 символов", text: $vm.userPassword)
                        .appInput(isError: vm.isUserPasswordError)
                }
                .opacity(show ? 1 : 0)
                .animation(.easeOut(duration: 0.5).delay(1.05), value: show)
            }
            
            Spacer()
            
            VStack(spacing: 16) {
                Text("Продолжая, ты принимаешь [условия сервиса](app://terms)")
                    .descr(fz: AppConstants.Fonts.terms)
                    .tint(.appPrimary)
                    .environment(\.openURL, OpenURLAction { _ in
                        vm.showTerms = true
                        return .handled
                    })
                    .sheet(isPresented: $vm.showTerms) {
                        AuthTermsView()
                            .presentationDetents([.large])
                            .presentationDragIndicator(.visible)
                    }
                
                Button {
                    vm.continueTapped()
                } label: {
                    HStack(spacing: 12) {
                        Text("Продолжить")
                        Image(systemName: "chevron.right")
                    }
                }
                .buttonStyle(AppButtonStyle())
                .disabled(!vm.canContinue)
                .opacity(vm.canContinue ? 1 : 0.4)
            }
            .frame(maxWidth: .infinity)
            .opacity(show ? 1 : 0)
            .animation(.easeOut(duration: 0.5).delay(1.25), value: show)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.appBg)
        .padding(.horizontal, AppConstants.Layout.offsetPage)
        .onAppear { if isActive { show = true } }
        .onChange(of: isActive) { _, active in if active { show = true }}
    }
}
