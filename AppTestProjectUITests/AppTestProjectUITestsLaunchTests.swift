//
//  AppTestProjectUITestsLaunchTests.swift
//  AppTestProject
//
//  Created by Konstantin Kroshkin on 01.03.2026.
//  Copyright © 2026 ___ORGANIZATIONNAME___. All rights reserved.
//
    

import XCTest

final class AppTestProjectUITestsLaunchTests: XCTestCase {

    override class var runsForEachTargetApplicationUIConfiguration: Bool {
        true
    }

    override func setUpWithError() throws {
        continueAfterFailure = false
    }

    @MainActor
    func testLaunch() throws {
        let app = XCUIApplication()
        app.launch()

        // Insert steps here to perform after app launch but before taking a screenshot,
        // such as logging into a test account or navigating somewhere in the app

        let attachment = XCTAttachment(screenshot: app.screenshot())
        attachment.name = "Launch Screen"
        attachment.lifetime = .keepAlways
        add(attachment)
    }
}
