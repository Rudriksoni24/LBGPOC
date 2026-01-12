//
//  UsersMockApiClientTest.swift
//  LBGPOC
//
//  Created by Rudrik on 2026-01-09.
//

import XCTest
@testable import LBGPOC

@MainActor
final class UsersMockApiClientTest: XCTestCase {
    
    override func setUp() {
        super.setUp()
        URLProtocol.registerClass(MockURLProtocol.self)
    }
    
    override func tearDown() {
        super.tearDown()
        LBGPOCTests.MockURLProtocol.mockResponse = nil
        URLProtocol.unregisterClass(MockURLProtocol.self)
    }
    
    func test_apiCall_Success() async throws {
        let expectedData: [User] = [User(id: 1, name: "Rudrik", username: "rudrik", email: "rudriksoni@gmail.com", phone: "8460394107", address: Address(city: "Pune", zipcode: "411057"))]
        let mockData = try JSONEncoder().encode(expectedData)
        let response = HTTPURLResponse(url: EndPoint.user.url, statusCode: 200, httpVersion: nil, headerFields: nil)!
        MockURLProtocol.mockResponse = MockURLProtocol.MockResponse(data: mockData, response: response, error: nil)
        let apiClient = ApiClient()
        let users: [User] = try await apiClient.apiCall(endPoint: .user)
        
        XCTAssertEqual(users.count, 1)
        XCTAssertEqual(users.first?.name, "Rudrik")
    }
    
    func test_apiCall_networkError() async {
        let nonHttpResponse = URLResponse(url: EndPoint.user.url, mimeType: nil, expectedContentLength: 0, textEncodingName: nil)
        MockURLProtocol.mockResponse = MockURLProtocol.MockResponse(data: Data(), response: nonHttpResponse, error: nil)
        let apiClient = ApiClient()
        do {
            let users: [User] = try await apiClient.apiCall(endPoint: .user)
            XCTFail("Should throw")
        } catch let error as ApiError {
            XCTAssertEqual(error, .networkError)
        } catch {
            XCTFail("Unexpected error: \(error)")
        }
    }
    
    func test_apiCall_serverError_404() async {
        let response = HTTPURLResponse(url: EndPoint.user.url, statusCode: 404, httpVersion: nil, headerFields: nil)!
        MockURLProtocol.mockResponse = MockURLProtocol.MockResponse(data: Data(), response: response, error: nil)
        
        let apiClient = ApiClient()
        do {
            let users: [User] = try await apiClient.apiCall(endPoint: .user)
            XCTFail("Should throw")
        } catch let error as ApiError {
            XCTAssertEqual(error, .serverError(404))
        } catch {
            XCTFail("Unexpected error: \(error)")
        }
    }
    
    func test_apiCall_serverError_500() async {
        let response = HTTPURLResponse(url: EndPoint.user.url, statusCode: 500, httpVersion: nil, headerFields: nil)!
        MockURLProtocol.mockResponse = MockURLProtocol.MockResponse(data: Data(), response: response, error: nil)
        
        let apiClient = ApiClient()
        do {
            let users: [User] = try await apiClient.apiCall(endPoint: .user)
            XCTFail("Should throw")
        } catch let error as ApiError {
            XCTAssertEqual(error, .serverError(500))
        } catch {
            XCTFail("Unexpected error: \(error)")
        }
    }
    
    func test_apiCall_decodingError() async {
        let invalidData = #"invalid json"#.data(using: .utf8)!
        let response = HTTPURLResponse(url: EndPoint.user.url, statusCode: 200, httpVersion: nil, headerFields: nil)!
        MockURLProtocol.mockResponse = MockURLProtocol.MockResponse(data: invalidData, response: response, error: nil)
        
        let apiClient = ApiClient()
        do {
            let users: [User] = try await apiClient.apiCall(endPoint: .user)
            XCTFail("Should throw")
        } catch let error as ApiError {
            XCTAssertEqual(error, .decodingError)
        } catch {
            XCTFail("Unexpected error: \(error)")
        }
    }
}

