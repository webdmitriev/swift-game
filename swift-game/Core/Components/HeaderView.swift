//
//  HeaderView.swift
//  swift-game
//
//  Created by Олег Дмитриев on 29.11.2026.
//

import SwiftUI

struct HeaderView: View {
    var body: some View {
        HStack(spacing: 8) {
            LogotypeView()
            
            Spacer()

            Button {
                //
            } label: {
                Text("Пропустить")
                    .label()
            }
        }
        .padding(.horizontal, AppConstants.Layout.offsetPage)
    }
}
