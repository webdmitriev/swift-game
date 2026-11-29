//
//  AuthStepProfileView.swift
//  swift-game
//
//  Created by Олег Дмитриев on 29.11.2026.
//

import SwiftUI

struct AuthStepProfileView: View {
    @State var vm: AuthViewModel
    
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
                Text("Создадим профиль")
                    .label(width: .infinity)

                Text("Как к тебе обращаться?")
                    .title(width: .infinity)

                Text("Сохраним прогресс и соберём план подготовки.")
                    .descr(width: .infinity)
            }
            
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
                
                VStack(spacing: 4) {
                    Text("Email")
                        .label(width: .infinity, color: AppConstants.Colors.appText)
                    
                    TextField("Email", text: $vm.userEmail)
                        .appInput()
                        .keyboardType(.emailAddress)
                        .textInputAutocapitalization(.words)
                        .autocorrectionDisabled()
                }
                
                VStack(spacing: 4) {
                    Text("Пароль")
                        .label(width: .infinity, color: AppConstants.Colors.appText)
                    
                    SecureField("Не менее 8 символов", text: $vm.userPassword)
                        .appInput(isError: vm.isUserPasswordError)
                }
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
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.appBg)
        .padding(.horizontal, AppConstants.Layout.offsetPage)
    }
}
