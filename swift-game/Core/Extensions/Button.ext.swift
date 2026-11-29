//
//  Button.ext.swift
//  swift-game
//
//  Created by Олег Дмитриев on 29.11.2026.
//

import SwiftUI

struct AppButtonStyle: ButtonStyle {
    var bg: Color = .appPrimary
    var textColor: Color = .white
    
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: 16, weight: .black))
            .foregroundStyle(textColor)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 20)
            .padding(.horizontal, 16)
            .background(bg, in: RoundedRectangle(cornerRadius: AppConstants.Layout.brsDefault))
            .opacity(configuration.isPressed ? 0.7 : 1)
    }
}

extension ButtonStyle where Self == AppButtonStyle {
    static func app(background: Color = .appPrimary, textColor: Color = .white) -> AppButtonStyle {
        AppButtonStyle(bg: background, textColor: textColor)
    }
}
