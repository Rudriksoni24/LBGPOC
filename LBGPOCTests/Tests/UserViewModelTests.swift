//
//  UsersListViewModelTests.swift
//  LBGPOCTests
//
//  Created by Rudrik on 2026-01-08.
//

import XCTest
@testable import LBGPOC

@MainActor
final class UserViewModelTests: XCTestCase {

    func test_fetchUsers_succcess() async{
        let mockApi = MockApiClient()
        mockApi.usersResponse = .success([
            User(id: 1, name: "Rudrik", username: "rudrik", email: "rudriksoni@gmail.com", phone: "8460394107", address: Address(city: "Pune", zipcode: "411057"))])
        
        let userService = UserService(apiClient: mockApi)
        
        let viewModel = UserViewModel(userService: userService)
        
        XCTAssertEqual(viewModel.apiCallState, .idle)
        
        await viewModel.fetchUser()
        
        XCTAssertEqual(viewModel.users.count, 1)
        XCTAssertEqual(viewModel.users.first?.name, "Rudrik")
        XCTAssertEqual(viewModel.apiCallState, .success)
    }
    
    func test_fetchUsers_failure_decodingError() async{
        let mockApi = MockApiClient()
        mockApi.usersResponse = .failure(ApiError.decodingError)
        
        let userService = UserService(apiClient: mockApi)
        
        let viewModel = UserViewModel(userService: userService)
        
        await viewModel.fetchUser()
        
        XCTAssertEqual(viewModel.errorMessage, "Decoding Error")
        XCTAssertEqual(viewModel.apiCallState, .error)
        XCTAssertNil(viewModel.users.first)
    }
    
    func test_fetchUsers_failure_invalidURLError() async{
        let mockApi = MockApiClient()
        mockApi.usersResponse = .failure(ApiError.invalidURL)
        
        let userService = UserService(apiClient: mockApi)
        
        let viewModel = UserViewModel(userService: userService)
        await viewModel.fetchUser()
        XCTAssertEqual(viewModel.errorMessage, "Invalid URL")
        XCTAssertEqual(viewModel.apiCallState, .error)
    }
    
    func test_fetchUsers_failure_serverError() async{
        let mockApi = MockApiClient()
        mockApi.usersResponse = .failure(ApiError.serverError(500))
        
        let userService = UserService(apiClient: mockApi)
        
        let viewModel = UserViewModel(userService: userService)
        await viewModel.fetchUser()
        XCTAssertEqual(viewModel.errorMessage, "Server Error with code: 500")
        XCTAssertEqual(viewModel.apiCallState, .error)
    }
    
    func test_fetchUsers_failure_unknownError() async{
        let mockApi = MockApiClient()
        mockApi.usersResponse = .failure(ApiError.unknown("Something went wrong"))
        
        let userService = UserService(apiClient: mockApi)
        
        let viewModel = UserViewModel(userService: userService)
        await viewModel.fetchUser()
        XCTAssertEqual(viewModel.errorMessage, "Unknown error has occured: Something went wrong")
        XCTAssertEqual(viewModel.apiCallState, .error)
    }
    
    func test_fetchUsers_failure_networkError() async{
        let mockApi = MockApiClient()
        mockApi.usersResponse = .failure(ApiError.networkError)
        
        let userService = UserService(apiClient: mockApi)
        
        let viewModel = UserViewModel(userService: userService)
        await viewModel.fetchUser()
        XCTAssertEqual(viewModel.errorMessage, "Network Error")
        XCTAssertEqual(viewModel.apiCallState, .error)
    }
    
    func test_fetchUsers_MockUserService_succcess() async{
        
        let mockUserService = MockUserService()
        
        let viewModel = UserViewModel(userService: mockUserService)
        
        XCTAssertEqual(viewModel.apiCallState, .idle)
        
        await viewModel.fetchUser()
        
        XCTAssertEqual(viewModel.users.count, 1)
        XCTAssertEqual(viewModel.users.first?.name, "Rudrik")
        XCTAssertEqual(viewModel.apiCallState, .success)
    }
    
    func test_fetchUsers_MockUserService_failure_decodingError() async{
        
        let mockUserService = MockUserService()
        mockUserService.shouldFailWith = .decodingError
        
        let viewModel = UserViewModel(userService: mockUserService)
        
        await viewModel.fetchUser()
        
        XCTAssertEqual(viewModel.errorMessage, "Decoding Error")
        XCTAssertEqual(viewModel.apiCallState, .error)
        XCTAssertNil(viewModel.users.first)
    }
    
    func test_fetchUsers_MockUserService_failure_invalidURLError() async{
        let mockUserService = MockUserService()
        mockUserService.shouldFailWith = .invalidURL
        
        let viewModel = UserViewModel(userService: mockUserService)
        
        await viewModel.fetchUser()
        XCTAssertEqual(viewModel.errorMessage, "Invalid URL")
        XCTAssertEqual(viewModel.apiCallState, .error)
    }
    
    func test_fetchUsers_MockUserService_failure_serverError() async{
        let mockUserService = MockUserService()
        mockUserService.shouldFailWith = .serverError(500)
        
        let viewModel = UserViewModel(userService: mockUserService)
        
        await viewModel.fetchUser()
        XCTAssertEqual(viewModel.errorMessage, "Server Error with code: 500")
        XCTAssertEqual(viewModel.apiCallState, .error)
    }
    
    func test_fetchUsers_MockUserService_failure_unknownError() async{
        let mockUserService = MockUserService()
        mockUserService.shouldFailWith = .unknown("Something went wrong")
        
        let viewModel = UserViewModel(userService: mockUserService)
        
        await viewModel.fetchUser()
        XCTAssertEqual(viewModel.errorMessage, "Unknown error has occured: Something went wrong")
        XCTAssertEqual(viewModel.apiCallState, .error)
    }
    
    func test_fetchUsers_MockUserService_failure_networkError() async{
        let mockUserService = MockUserService()
        mockUserService.shouldFailWith = .networkError
        
        let viewModel = UserViewModel(userService: mockUserService)
        
        await viewModel.fetchUser()
        XCTAssertEqual(viewModel.errorMessage, "Network Error")
        XCTAssertEqual(viewModel.apiCallState, .error)
    }
    
    func test_fetchUsers_networkAvailable_apiSuccess() async {
        let mockService = MockUserService()
        let mockNetwork = MockNetworkDetection(isConnectedToInternet: true)
        
        let viewModel = UserViewModel(
            userService: mockService,
            networkDetection: mockNetwork
        )
        
        await viewModel.fetchUser()
        
        XCTAssertEqual(viewModel.apiCallState, .success)
        XCTAssertEqual(viewModel.users.count, 1)
        XCTAssertNil(viewModel.errorMessage)
    }
    
    func test_fetchUsers_networkUnavailable_blocksApiCall() async {
        let mockService = MockUserService()
        let mockNetwork = MockNetworkDetection(isConnectedToInternet: false)
        
        let viewModel = UserViewModel(
            userService: mockService,
            networkDetection: mockNetwork
        )
        
        await viewModel.fetchUser()
        
        XCTAssertEqual(viewModel.apiCallState, .error)
        XCTAssertEqual(viewModel.errorMessage, ApiError.networkError.errorDescription)
        XCTAssertEqual(viewModel.users.count, 0)
    }
    
    func test_networkChecker_online() async {
        let detection = MockNetworkDetection(isConnectedToInternet: true)
        let result = await detection.isConnectedToInternet()
        XCTAssertTrue(result)
    }
        
    func test_networkChecker_offline() async {
        let detection = MockNetworkDetection(isConnectedToInternet: false)
        let result = await detection.isConnectedToInternet()
        XCTAssertFalse(result)
    }
}
