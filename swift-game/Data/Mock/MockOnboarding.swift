//
//  MockOnboarding.swift
//  swift-game
//
//  Created by Олег Дмитриев on 28.11.2026.
//

import Foundation

enum MockOnboarding {
    static let all: [Onboarding] = [
        Onboarding(thumbnaulColor: "#fff", icon: "</>", energy: "+10",
                   supTitle: "Учись по 10 минут", title: "Собеседование больше не пугает",
                   descr: "Короткие уроки по Swift, iOS и архитектуре. Только то, что действительно спрашивают.",
                   categories: ["Swift", "UIKit", "Concurrency"]),
//        Onboarding(thumbnaulColor: "#eee", icon: "", energy: "+10",
//                   supTitle: "Персональный маршрут", title: "Путь под твой грейд",
//                   descr: "Выбери уровень, а мы соберём программу и будем открывать новые модули по мере прогресса.",
//                   categories: ["Junior", "Middle", "Senior"]),
//        Onboarding(thumbnaulColor: "#ooo", icon: "", energy: "+10",
//                   supTitle: "Практикуйся каждый день", title: "Расти без выгорания",
//                   descr: "Поддерживай серию, зарабатывай XP и разбирай каждый ответ, чтобы запомнить надолго.",
//                   categories: ["Streak", "XP", "Разборы"])
    ]
}
