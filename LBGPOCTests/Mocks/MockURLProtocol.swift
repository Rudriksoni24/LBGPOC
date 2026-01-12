//
//  MockURLProtocol.swift
//  LBGPOC
//
//  Created by Rudrik on 2026-01-09.
//

import Foundation

class MockURLProtocol: URLProtocol {
    static var mockResponse: MockResponse?
    
    struct MockResponse {
        let data: Data
        let response: URLResponse
        let error: Error?
    }
    
    override class func canInit(with request: URLRequest) -> Bool {
        return true
    }
    
    override class func canonicalRequest(for request: URLRequest) -> URLRequest {
        return request
    }
    
    override func startLoading() {
        if let error = MockURLProtocol.mockResponse?.error {
            client?.urlProtocol(self, didFailWithError: error)
        } else {
            let response = MockURLProtocol.mockResponse?.response ?? HTTPURLResponse(url: request.url!, statusCode: 200, httpVersion: nil, headerFields: nil)!
            client?.urlProtocol(self, didReceive: response, cacheStoragePolicy: .notAllowed)
            if let data = MockURLProtocol.mockResponse?.data {
                client?.urlProtocol(self, didLoad: data)
            }
            client?.urlProtocolDidFinishLoading(self)
        }
    }
    
    override func stopLoading() {
        
    }
}
