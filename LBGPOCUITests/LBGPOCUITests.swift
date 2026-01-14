//
//  LBGPOCUITests.swift
//  LBGPOCUITests
//
//  Created by Rudrik on 2026-01-11.
//

import XCTest
@testable import LBGPOC

final class LBGPOCUITests: XCTestCase {

    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.

        // In UI tests it is usually best to stop immediately when a failure occurs.
        continueAfterFailure = false

        // In UI tests it’s important to set the initial state - such as interface orientation - required for your tests before they run. The setUp method is a good place to do this.
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }

    @MainActor
    func testExample() throws {
        // UI tests must launch the application that they test.
        let app = XCUIApplication()
        app.launch()

        // Use XCTAssert and related functions to verify your tests produce the correct results.
    }

    @MainActor
    func testLaunchPerformance() throws {
        // This measures how long it takes to launch your application.
        measure(metrics: [XCTApplicationLaunchMetric()]) {
            XCUIApplication().launch()
        }
    }
    
    func testUserDetailsShowsCorrectInformation() throws {
        
        let app = XCUIApplication()
        XCUIDevice.shared.orientation = .portrait
        
        let firstUserName = app.staticTexts["Leanne Graham"]
        XCTAssertTrue(firstUserName.waitForExistence(timeout: 10.0))
        
        let userList = app.otherElements.firstMatch
        let firstRow = userList.children(matching: .any).element(boundBy: 0)
        
        XCTAssertTrue(firstRow.waitForExistence(timeout: 3.0))
        firstRow.tap()
        
        XCTAssertTrue(app.staticTexts["Personal Information"].exists)
        XCTAssertTrue(app.staticTexts["Contact Information"].exists)
        XCTAssertTrue(app.staticTexts["Address"].exists)
        
        let nameValue = app.staticTexts["userNameValue"]
        let usernameValue = app.staticTexts["userNameValue"]
        let emailValue = app.staticTexts["userEmailValue"]
        let phoneValue = app.staticTexts["userPhoneValue"]
        let cityValue = app.staticTexts["userCityValue"]
        
        XCTAssertTrue(nameValue.exists)
        XCTAssertTrue(usernameValue.exists)
        XCTAssertTrue(emailValue.exists)
        XCTAssertTrue(phoneValue.exists)
        XCTAssertTrue(cityValue.exists)
        
        let navTitle = app.staticTexts["User Profile"]
        XCTAssertTrue(navTitle.exists)
    }
}
