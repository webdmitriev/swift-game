//
//  AppConstants.swift
//  swift-game
//
//  Created by Олег Дмитриев on 28.11.2026.
//

import SwiftUI

enum AppConstants {
    enum Layout {
        static let offsetPage: CGFloat = 24
        static let brsDefault: CGFloat = 14
        static let brsOnboarding: CGFloat = 30
        static let brsCategory: CGFloat = 4
        static let brsIcons: CGFloat = 20
        static var screenWidth: CGFloat {
            (UIApplication.shared.connectedScenes.first as? UIWindowScene)?
                .screen.bounds.width ?? 0
        }
    }
    
    enum Colors {
        static let appPrimary   = Color(hex: "#25A674")
        static let appText      = Color(hex: "#1D3029")
        static let appTextGray  = Color(hex: "#86958F")
        static let appGray      = Color(hex: "#86958F")
        static let appViolet    = Color(hex: "#6852CD")
        static let appAmber     = Color(hex: "#DB7929")
    }
    
    enum Fonts {
        static let label: CGFloat = 14
        static let title: CGFloat = 32
        static let descr: CGFloat = 16
        static let category: CGFloat = 14
        static let terms: CGFloat = 12
    }
}
