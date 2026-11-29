//
//  Text.ext.swift
//  swift-game
//
//  Created by Олег Дмитриев on 29.11.2026.
//

import SwiftUI

extension Text {
    func label(width: CGFloat? = nil, color: Color = AppConstants.Colors.appTextGray) -> some View {
        self
            .frame(maxWidth: width, alignment: .leading)
            .font(.system(size: AppConstants.Fonts.label, weight: .bold))
            .foregroundStyle(color)
    }
    
    func title(width: CGFloat? = nil) -> some View {
        self
            .frame(maxWidth: width, alignment: .leading)
            .font(.system(size: AppConstants.Fonts.title, weight: .black))
            .foregroundStyle(AppConstants.Colors.appText)
    }
    
    func descr(width: CGFloat? = nil, fz: CGFloat = AppConstants.Fonts.descr) -> some View {
        self
            .frame(maxWidth: width, alignment: .leading)
            .font(.system(size: fz, weight: .regular))
            .foregroundStyle(AppConstants.Colors.appTextGray)
    }
    
    func category() -> some View {
        self
            .font(.system(size: AppConstants.Fonts.category, weight: .bold))
            .foregroundStyle(AppConstants.Colors.appTextGray)
            .padding(.vertical, 6)
            .padding(.horizontal, 12)
            .overlay {
                RoundedRectangle(cornerRadius: AppConstants.Layout.brsCategory)
                    .stroke(Color.appTextGray.opacity(0.8), lineWidth: 1)
            }
    }
}
