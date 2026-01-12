//
//  NetworkDetection.swift
//  LBGPOC
//
//  Created by Rudrik on 2026-01-12.
//

import Network
import Foundation

protocol NetworkDetectionProtocol {
    func isConnectedToInternet() async -> Bool
}

final class NetworkDetection: NetworkDetectionProtocol {
    func isConnectedToInternet() async -> Bool {
        await withCheckedContinuation { continuation in
            let monitor = NWPathMonitor()
            monitor.pathUpdateHandler = { path in
                continuation.resume(returning: path.status == .satisfied)
                monitor.cancel()
            }
            monitor.start(queue: .main)
        }
    }
}
