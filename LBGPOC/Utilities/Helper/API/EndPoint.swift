//
//  EndPoint.swift
//  LBGPOC
//
//  Created by Rudrik on 2026-01-11.
//

import Foundation

enum EndPoint {
    case user
    
    var baseURL: URL {
        guard let url = URL(string: "https://jsonplaceholder.typicode.com/") else {
            fatalError("Invalid URL")
        }
        return url
    }
    var path: String {
        switch self {
        case .user:
            return "users"
        }
    }
    var url: URL {
        var url = self.baseURL
        url.appendPathComponent(self.path)
        return url
    }
}
