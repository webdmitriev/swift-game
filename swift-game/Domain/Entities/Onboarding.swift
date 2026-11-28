//
//  Onboarding.swift
//  swift-game
//
//  Created by Олег Дмитриев on 28.11.2026.
//

import Foundation

struct Onboarding: Identifiable {
    let id: String = UUID().uuidString
    let thumbnaulColor: String
    let icon: String
    let energy: String
    let supTitle: String
    let title: String
    let descr: String
    let categories: [String]
}
