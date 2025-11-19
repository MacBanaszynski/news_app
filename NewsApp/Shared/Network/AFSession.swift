//
//  AFSession.swift
//  NewsApp
//
//  Created by Maciej Banaszyński on 17/11/2025.
//
import Alamofire
import ComposableArchitecture
import Foundation

struct AFSession {
    var request: @Sendable (_ endpoint: Endpoint) async throws -> Data
}

extension AFSession: DependencyKey {
    static let liveValue = AFSession { endpoint in
        
        let logger = LoggingInterceptor()
        
        let session = Session(
            eventMonitors: [logger]
        )
        
        let request = await session.request(
            endpoint.url,
            method: endpoint.method,
            parameters: endpoint.parameters,
            encoding: endpoint.encoding,
            headers: endpoint.headers
        )
            .validate(statusCode: 200..<300)
            .serializingData()
        
        do {
            return try await request.value
        } catch {
            throw APIError.underlying(error)
        }
    }
}


extension DependencyValues {
    var afSession: AFSession {
        get { self[AFSession.self] }
        set { self[AFSession.self] = newValue }
    }
}

