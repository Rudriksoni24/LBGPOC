//
//  ApiError.swift
//  LBGPOC
//
//  Created by Rudrik on 2026-01-11.
//
import Foundation

enum ApiError: Error, Equatable, LocalizedError {
    case invalidURL
    case networkError
    case decodingError
    case serverError(Int)
    case unknown(String)
    case none
}

extension ApiError {
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid URL"
        case .networkError:
            return "Network Error"
        case .decodingError:
            return "Decoding Error"
        case .serverError(let code):
            return "Server Error with code: \(code)"
        case .unknown(let message):
            return "Unknown error has occured: \(message)"
        case .none:
            return "Unknown Error Occurred. Please try after sometime"
        }
    }
}
