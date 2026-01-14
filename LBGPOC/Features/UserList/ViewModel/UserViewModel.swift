//
//  UserViewModel.swift
//  LBGPOC
//
//  Created by Rudrik on 2026-01-11.
//
import Foundation
internal import Combine

final class UserViewModel: ObservableObject {
    @Published var users: [User] = []
    @Published var apiCallState: APICallState = .idle
    @Published var errorMessage: String?
    
    private var userService: UserServiceProtocol
    private let networkDetection: NetworkDetectionProtocol
    
    init(userService: UserServiceProtocol = UserService(),
         networkDetection: NetworkDetectionProtocol = NetworkDetection()) {
        self.userService = userService
        self.networkDetection = networkDetection
    }
    
    @MainActor
    func fetchUser() async {
        apiCallState = .loading
        let isConnected = await networkDetection.isConnectedToInternet()
        guard isConnected else {
            apiCallState = .error
            self.errorMessage = ApiError.networkError.errorDescription
            return
        }
        do {
            let userResults = try await userService.fetchUsers()
            apiCallState = .success
            self.users = userResults
        } catch {
            apiCallState = .error
            self.errorMessage = error.localizedDescription
        }
    }
}
