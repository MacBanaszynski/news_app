//
//  AppConfig.swift
//  NewsApp
//
//  Created by Maciej Banaszyński on 17/11/2025.
//
import Foundation

struct AppConfig: Equatable, Sendable {
    let newsApiKey: String
    let baseURL: URL

    static func load() -> AppConfig {
        let newsApiKey = Bundle.main.object(forInfoDictionaryKey: "NEWS_API_KEY") as? String ?? ""
        let baseURLString = Bundle.main.object(forInfoDictionaryKey: "BASE_URL") as? String ?? ""

        return AppConfig(
            newsApiKey: newsApiKey,
            baseURL: URL(string: baseURLString)!
        )
    }
}


