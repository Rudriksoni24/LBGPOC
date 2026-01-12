//
//  LBGPOCApp.swift
//  LBGPOC
//
//  Created by Rudrik on 2026-01-11.
//

import SwiftUI

@main
struct LBGPOCApp: App {
    
    @State private var isJailBroken = false
    private let detection: JailBreakDetectionProtocol
    
    init() {
        self.detection = JailBreakDetection()
        self.isJailBroken = detection.isJailBroken
    }
    
    var body: some Scene {
        WindowGroup {
            if isJailBroken {
                JailBreakView()
            } else {
                UsersListView()
            }
        }
    }
}
