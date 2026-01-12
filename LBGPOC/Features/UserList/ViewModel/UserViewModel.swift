//
//  UserViewModel.swift
//  LBGPOC
//
//  Created by Rudrik on 2026-01-11.
//
import Foundation
internal import Combine

@MainActor
final class UserViewModel: ObservableObject{
    @Published var users: [User] = []
    @Published var apiCallState: APICallState = .idle
    @Published var errorMessage: String?
    
    private var userService: UserServiceProtocol
    
    init(userService: UserServiceProtocol = UserService()){
        self.userService = userService
    }
    
    func fetchUser() async{
        apiCallState = .loading
        do {
            let userResults = try await userService.fetchUsers()
            apiCallState = .success
            self.users = userResults
        }
        catch{
            apiCallState = .error
            self.errorMessage = error.localizedDescription
        }
    }
}
