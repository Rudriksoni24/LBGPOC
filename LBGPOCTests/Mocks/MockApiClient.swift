//
//  MockApiClient.swift
//  LBGPOC
//
//  Created by Rudrik on 2026-01-12.
//


import Foundation
@testable import LBGPOC

final class MockApiClient: ApiClientProtocol {
    var usersResponse: Result<[User], ApiError> = .success([])
    
    func apiCall<T>(endPoint endpoint: EndPoint) async throws -> T where T : Decodable{
        switch usersResponse {
        case .success(let value):
            return value as! T
        case .failure(let error):
            throw error
        }
    }
}
