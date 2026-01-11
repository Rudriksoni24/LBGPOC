//
//  ApiClient.swift
//  LBGPOC
//
//  Created by Rudrik on 2026-01-11.
//

import Foundation

class ApiClient : ApiClientProtocol {
    
    private let session: URLSession
    init(session: URLSession = .shared) {
        self.session = session
    }
    
    func apiCall<T: Decodable>(endPoint: EndPoint) async throws -> T {
        let endPointURL = endPoint.url
        let (data, response) = try await session.data(from: endPointURL)
        guard let http = response as? HTTPURLResponse else{
            throw ApiError.networkError
        }
        guard 200..<300 ~= http.statusCode else{
            throw ApiError.serverError(http.statusCode)
        }
        do{
            return try JSONDecoder().decode(T.self, from: data)
        }
        catch{
            throw ApiError.decodingError
        }
    }
}
