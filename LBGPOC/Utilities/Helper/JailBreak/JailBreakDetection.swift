//
//  JailBreakDetection.swift
//  LBGPOC
//
//  Created by Rudrik on 2026-01-12.
//
import Foundation

protocol JailBreakDetectionProtocol {
    var isJailBroken: Bool { get }
}

class JailBreakDetection: JailBreakDetectionProtocol {
    
    private static let suspiciousPaths = [
        "/Applications/Cydia.app",
        "/Applications/Sileo.app",
        "/usr/sbin/sshd",
        "/bin/bash",
        "/Library/MobileSubstrate/MobileSubstrate.dylib"
    ]
    
    let fileManager: FileManager
    
    init(fileManager: FileManager = .default) {
        self.fileManager = fileManager
    }
    
    var isJailBroken: Bool {
#if targetEnvironment(simulator)
        return false
#else
        return checkFiles() || checkSandBoxWrite()
#endif
    }
    
    func checkFiles() -> Bool {
        JailBreakDetection.suspiciousPaths.contains { path in
            fileManager.fileExists(atPath: path)
        }
    }
    
    func checkSandBoxWrite() -> Bool {
        let testFile = "/private/jailbreak_test_\(UUID().uuidString)"
        let testData = Data("test".utf8)
        
        let created = fileManager.createFile(atPath: testFile,
                                             contents: testData,
                                             attributes: nil)
        return created
        
    }
}
