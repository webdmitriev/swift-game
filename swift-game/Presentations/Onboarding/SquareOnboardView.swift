//
//  SquareOnboardView.swift
//  swift-game
//
//  Created by Олег Дмитриев on 29.11.2026.
//

import SwiftUI

struct SquareOnboardView: View {
    var image: String
    var bg: String
    var xp: String
    
    var circleSize: CGFloat {
        AppConstants.Layout.screenWidth - AppConstants.Layout.offsetPage * 2
    }
    
    var body: some View {
        ZStack {
            PulsingCircle(size: circleSize / 1.1, bg: bg, delay: 0)

            PulsingCircle(size: circleSize / 1.5, bg: bg, delay: 1.2)
            
            FloatingBlock(image: "icon-academic", imageSize: 36, sizeBlock: 94, degrees: 7, opacity: 0.6, bg: bg, delay: 0)
                .offset(x: 72, y: -12)
                
            FloatingBlock(image: image, imageSize: 48, sizeBlock: 124, degrees: -4, opacity: 0.9, bg: bg, delay: 0.7)
                .offset(x: -10)
            
            XpBadge(xp: xp, delay: 1.1)
                .offset(x: 52, y: 84)
        }
        .frame(width: circleSize, height: circleSize / 1.2)
        .background(Color(hex: bg).opacity(0.1))
        .clipShape(RoundedRectangle(cornerRadius: AppConstants.Layout.brsOnboarding))
    }
}

private struct PulsingCircle: View {
    let size: CGFloat
    let bg: String
    var delay: Double = 0
    
    @State private var isPulsing = false
    
    var body: some View {
        Circle()
            .frame(width: size, height: size)
            .foregroundStyle(.clear)
            .overlay {
                Circle()
                    .stroke(Color(hex: bg).opacity(isPulsing ? 0.2 : 0.1), lineWidth: 2)
            }
            .scaleEffect(isPulsing ? 1.06 : 1.0)
            .onAppear {
                withAnimation(
                    .easeInOut(duration: 2.4)
                    .repeatForever(autoreverses: true)
                    .delay(delay)
                ) {
                    isPulsing = true
                }
            }
    }
}

private struct FloatingBlock: View {
    let image: String
    let imageSize: CGFloat
    let sizeBlock: CGFloat
    let degrees: Double
    let opacity: Double
    let bg: String
    var delay: Double = 0
    
    @State private var isFloating = false
    
    var body: some View {
        RoundedRectangle(cornerRadius: AppConstants.Layout.brsOnboarding)
            .frame(width: sizeBlock, height: sizeBlock)
            .foregroundStyle(.white)
            .rotationEffect(.degrees(degrees))
            .shadow(color: Color(hex: bg).opacity(0.2), radius: 8, x: 0, y: 4)
            .overlay {
                Image(image)
                    .resizable()
                    .renderingMode(.template)
                    .frame(width: imageSize, height: imageSize)
                    .foregroundStyle(Color(hex: bg))
            }
            .opacity(opacity)
            .offset(y: isFloating ? -8 : 8)
            .onAppear {
                withAnimation(
                    .easeInOut(duration: 2.0)
                    .repeatForever(autoreverses: true)
                    .delay(delay)
                ) {
                    isFloating = true
                }
            }
    }
}

private struct XpBadge: View {
    var xp: String
    var delay: Double = 0
    
    @State private var isFloating = false
    
    var body: some View {
        HStack(spacing: 8) {
            Image("icon-energy")
                .resizable()
                .renderingMode(.template)
                .scaledToFit()
                .foregroundStyle(.white)
                .frame(width: 16, height: 16)
            
            Text("\(xp) XP")
                .font(.system(size: 13, weight: .black))
                .foregroundStyle(.white)
        }
        .padding(.vertical, 11)
        .padding(.horizontal, 12)
        .background(.appText)
        .clipShape(RoundedRectangle(cornerRadius: AppConstants.Layout.brsDefault))
        .shadow(color: .appText.opacity(0.4), radius: 8, x: 0, y: 4)
        .rotationEffect(.degrees(3))
        .offset(y: isFloating ? -6 : 6)
        .onAppear {
            withAnimation(
                .easeInOut(duration: 2.0)
                .repeatForever(autoreverses: true)
                .delay(delay)
            ) {
                isFloating = true
            }
        }
    }
}
