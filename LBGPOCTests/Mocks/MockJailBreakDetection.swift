//
//  MockJailBreakDetection.swift
//  LBGPOC
//
//  Created by Rudrik on 2026-01-09.
//

import Foundation
@testable import LBGPOC

struct MockJailBreakDetection: JailBreakDetectionProtocol {
    let isJailBroken: Bool
    
    init(isJailbroken: Bool = false) {
        isJailBroken = isJailbroken
    }
    
    var isJailbroken: Bool {
        isJailBroken
    }
}
