//
//  APIError.swift
//  NewsApp
//
//  Created by Maciej Banaszyński on 17/11/2025.
//
import Foundation

enum APIError: Error, Equatable {
    case invalidURL
    case decodingError
    case serverError(status: Int)
    case underlying(Error)
    case unknown
}

extension APIError {
    static func == (lhs: APIError, rhs: APIError) -> Bool {
        switch (lhs, rhs) {
        case (.invalidURL, .invalidURL):
            return true
        case (.decodingError, .decodingError):
            return true
        case let (.serverError(ls), .serverError(rs)):
            return ls == rs
        case let (.underlying(le), .underlying(re)):
            let ln = le as NSError
            let rn = re as NSError
            return ln.domain == rn.domain && ln.code == rn.code
        case (.unknown, .unknown):
            return true
        default:
            return false
        }
    }
}
