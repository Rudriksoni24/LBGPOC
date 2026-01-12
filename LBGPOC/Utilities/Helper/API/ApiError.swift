//
//  ApiError.swift
//  LBGPOC
//
//  Created by Rudrik on 2026-01-11.
//
enum ApiError: Error {
    case invalidURL
    case networkError
    case decodingError
    case serverError(Int)
    case unknown(String)
}

extension ApiError {
    var errorMessage: String {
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
        }
    }
}
