//
//  MockFileManager.swift
//  LBGPOC
//
//  Created by Rudrik on 2026-01-09.
//

import Foundation

class MockFileManager: FileManager {
    var fileExistsResult = false
    var writeShouldSucceed = false
    
    override func fileExists(atPath path: String) -> Bool {
        fileExistsResult
    }
    
    override func createFile(atPath path: String, contents data: Data?, attributes attr: [FileAttributeKey : Any]? = nil) -> Bool {
        writeShouldSucceed
    }
}

