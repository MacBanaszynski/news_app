//
//  LoggingInterceptor.swift
//  NewsApp
//
//  Created by Maciej Banaszyński on 17/11/2025.
//

import Alamofire
import Foundation

final class LoggingInterceptor: EventMonitor {
    
    let queue = DispatchQueue(label: "network-logging")

    func requestDidResume(_ request: Request) {
        guard let request = request.request else { return }
        
        print("""
        
        🔵 [REQUEST START]
        URL: \(request.url?.absoluteString ?? "nil")
        METHOD: \(request.httpMethod ?? "nil")
        HEADERS: \(request.allHTTPHeaderFields ?? [:])
        """)
        
        if let body = request.httpBody,
           let bodyString = String(data: body, encoding: .utf8),
           !bodyString.isEmpty {
            print("BODY: \(bodyString)")
        }
        
        print("🔵 [REQUEST END]\n")
    }

    func request<Value>(_ request: DataRequest,
                        didParseResponse response: DataResponse<Value, AFError>) {

        let url = response.request?.url?.absoluteString ?? "nil"
        let status = response.response?.statusCode ?? 0
        
        print("""
        
        🟢 [RESPONSE]
        URL: \(url)
        STATUS: \(status)
        """)
        
        switch response.result {
        case .success(let value):
            print("SUCCESS: \(value)")
            
        case .failure(let error):
            print("❌ ERROR: \(error.localizedDescription)")
            
            if let data = response.data,
               let bodyString = String(data: data, encoding: .utf8) {
                print("ERROR BODY: \(bodyString)")
            }
        }

        print("🟢 [END RESPONSE]\n")
    }
}
