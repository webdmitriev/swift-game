//
//  AuthView.swift
//  swift-game
//
//  Created by Олег Дмитриев on 28.11.2026.
//

import SwiftUI

struct AuthView: View {
    @State private var vm = AuthViewModel()
    
    var body: some View {
        Group {
            switch vm.step {
            case .profile:
                AuthStepProfileView(vm: vm)
                    .transition(.asymmetric(insertion: .move(edge: .leading),
                                            removal: .move(edge: .leading)))
            case .level:
                AuthStepLevelView(vm: vm)
                    .transition(.asymmetric(insertion: .move(edge: .trailing),
                                            removal: .move(edge: .leading)))
            }
        }
    }
}
