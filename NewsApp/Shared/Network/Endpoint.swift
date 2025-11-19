//
//  Endpoint.swift
//  NewsApp
//
//  Created by Maciej Banaszyński on 17/11/2025.
//
import Foundation
import Alamofire

struct Endpoint {
    let path: String
    let method: HTTPMethod
    var parameters: Parameters = [:]
    var headers: HTTPHeaders = []
    var encoding: ParameterEncoding = URLEncoding.default
}

extension Endpoint {
    var url: URL {
        AppConfig.load().baseURL.appendingPathComponent(path)
    }
}
