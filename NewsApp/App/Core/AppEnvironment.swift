//
//  AppEnvironment.swift
//  NewsApp
//
//  Created by Maciej Banaszyński on 17/11/2025.
//
import ComposableArchitecture

struct AppEnvironment {
    let config: AppConfig
    let apiClient: APIClient
}

extension AppEnvironment: DependencyKey {
    static let liveValue = AppEnvironment(
        config: AppConfig.load(),
        apiClient: .liveValue
    )
}

extension DependencyValues {
    var appEnvironment: AppEnvironment {
        get { self[AppEnvironment.self] }
        set { self[AppEnvironment.self] = newValue }
    }
}

