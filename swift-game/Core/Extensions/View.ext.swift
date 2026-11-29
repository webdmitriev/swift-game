//
//  View.ext.swift
//  swift-game
//
//  Created by Олег Дмитриев on 29.11.2026.
//

import SwiftUI

extension View {
    func appInput(isError: Bool = false) -> some View {
        self
            .font(.system(size: AppConstants.Fonts.descr, weight: .medium))
            .foregroundStyle(AppConstants.Colors.appText)
            .padding(.vertical, 14)
            .padding(.horizontal, 16)
            .background {
                RoundedRectangle(cornerRadius: AppConstants.Layout.brsDefault)
                    .fill(.white)
            }
            .overlay {
                RoundedRectangle(cornerRadius: AppConstants.Layout.brsDefault)
                    .stroke(isError ? Color.red : Color.appGray.opacity(0.2), lineWidth: 1)
            }
    }
}
