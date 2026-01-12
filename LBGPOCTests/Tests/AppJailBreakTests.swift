//
//  AppJailBreakTests.swift
//  LBGPOC
//
//  Created by Rudrik on 2026-01-09.
//
import XCTest
@testable import LBGPOC

final class AppJailBreakTests: XCTestCase {
    
    var mockFileManager: MockFileManager!
    var jailbreakDetector: JailBreakDetection!
    
    override func setUp() {
        super.setUp()
        mockFileManager = MockFileManager()
        jailbreakDetector = JailBreakDetection(fileManager: mockFileManager)
    }
    
    override func tearDown() {
        mockFileManager = nil
        jailbreakDetector = nil
        super.tearDown()
    }
    
    func test_jailbreakDetector_mockTrue() {
        let detector = MockJailBreakDetection(isJailbroken: true)
        XCTAssertTrue(detector.isJailbroken)
    }
    
    func test_jailbreakDetector_mockFalse() {
        let detector = MockJailBreakDetection(isJailbroken: false)
        XCTAssertFalse(detector.isJailbroken)
    }
    
    func test_checkFiles_noSuspiciousPaths_returnsFalse() {
        mockFileManager.fileExistsResult = false
        
        let result = jailbreakDetector.checkFiles()
        
        XCTAssertFalse(result)
    }
    
    func test_checkFiles_oneSuspiciousPathExists_returnsTrue() {
        mockFileManager.fileExistsResult = true
        
        let result = jailbreakDetector.checkFiles()
        
        XCTAssertTrue(result)
    }
    
    func test_checkSandBoxWrite_writeSucceeds_returnsTrue() {
        mockFileManager.writeShouldSucceed = true
        
        let result = jailbreakDetector.checkSandBoxWrite()
        
        XCTAssertTrue(result)
    }
    
    func test_checkSandBoxWrite_writeFails_returnsFalse() {
        mockFileManager.writeShouldSucceed = false
        
        let result = jailbreakDetector.checkSandBoxWrite()
        
        XCTAssertFalse(result)
    }
}

