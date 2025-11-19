//
//  APIClient.swift
//  NewsApp
//
//  Created by Maciej Banaszyński on 17/11/2025.
//
import Foundation
import Alamofire
import ComposableArchitecture

struct APIClient {
    var request: @Sendable (_ endpoint: Endpoint) async throws -> Data
}

extension APIClient: DependencyKey {
    static let liveValue = APIClient { endpoint in
        let data = try await DependencyValues.live.afSession.request(endpoint)
        return data
    }
}

extension DependencyValues {
    var apiClient: APIClient {
        get { self[APIClient.self] }
        set { self[APIClient.self] = newValue }
    }
}
