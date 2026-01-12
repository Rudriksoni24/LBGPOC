//
//  MockNetworkDetection.swift
//  LBGPOC
//
//  Created by Rudrik on 2026-01-09.
//
import Foundation
@testable import LBGPOC

struct MockNetworkDetection: NetworkDetectionProtocol {
    let isConnectedToInternet: Bool
    
    func isConnectedToInternet() async -> Bool {
        isConnectedToInternet
    }
}
