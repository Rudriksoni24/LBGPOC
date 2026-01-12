//
//  MockUserService.swift
//  LBGPOC
//
//  Created by Rudrik on 2026-01-12.
//


import Foundation
@testable import LBGPOC

final class MockUserService: UserServiceProtocol {
    
    var shouldFailWith: ApiError?
    
    func fetchUsers() async throws -> [User] {
        if let error = shouldFailWith {
            throw error
        }
        return [User(id: 1, name: "Rudrik", username: "rudrik", email: "rudriksoni@gmail.com", phone: "8460394107", address: Address(city: "Pune", zipcode: "411057"))]
    }
}
