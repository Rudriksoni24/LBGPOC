//
//  UserService.swift
//  LBGPOC
//
//  Created by Rudrik on 2026-01-11.
//

import Foundation

protocol UserServiceProtocol{
    func fetchUsers() async throws -> [User]
}

class UserService: UserServiceProtocol{
    
    let apiClient: ApiClientProtocol
    
    init(apiClient: ApiClientProtocol = ApiClient()) {
        self.apiClient = apiClient
    }
    
    func fetchUsers() async throws -> [User] {
        do{
            let endPoint:EndPoint = .User
            let response : [User] = try await apiClient.apiCall(endPoint: endPoint)
            return response
        }
        catch let apiError as ApiError{
            switch apiError{
            case .invalidURL:
                throw ApiError.invalidURL
            case .decodingError:
                throw ApiError.decodingError
            case .networkError:
                throw ApiError.networkError
            case .serverError(let code):
                throw ApiError.serverError(code)
            case .unknown(let message):
                throw ApiError.unknown(message)
            }
        }
        catch {
            throw ApiError.unknown(error.localizedDescription)
        }
    }
}
