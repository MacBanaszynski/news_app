//
//  Data+Ext.swift
//  NewsApp
//
//  Created by Maciej Banaszyński on 17/11/2025.
//
import Foundation

extension Data {
    var prettyJSONString: String? {
        guard
            let object = try? JSONSerialization.jsonObject(with: self, options: []),
            let data = try? JSONSerialization.data(withJSONObject: object, options: .prettyPrinted),
            let string = String(data: data, encoding: .utf8)
        else {
            return nil
        }
        return string
    }
}
