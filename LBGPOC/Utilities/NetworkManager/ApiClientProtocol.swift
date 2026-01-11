//
//  ApiClientProtocol.swift
//  LBGPOC
//
//  Created by Rudrik on 2026-01-11.
//

import Foundation

protocol ApiClientProtocol {
    func apiCall<T: Decodable> (endPoint: EndPoint) async throws -> T
}
