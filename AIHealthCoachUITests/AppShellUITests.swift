import XCTest

final class AppShellUITests: XCTestCase {
    override func setUpWithError() throws { continueAfterFailure = false }

    private func launch(language: String = "en", locale: String = "en_US", edge: String? = nil) -> XCUIApplication {
        let app = XCUIApplication()
        app.launchArguments += ["-AppleLanguages", "(\(language))", "-AppleLocale", locale]
        if let edge { app.launchArguments += ["-AHCEdgeState", edge] }
        app.launch()
        return app
    }

    private func element(withIdentifier identifier: String, in app: XCUIApplication) -> XCUIElement {
        app.descendants(matching: .any).matching(identifier: identifier).firstMatch
    }

    func testFiveDestinationIAAndSettingsToolbar() {
        let app = launch()
        for tab in ["Today", "Activity", "Nutrition", "Sleep", "Goals"] {
            XCTAssertTrue(app.tabBars.buttons[tab].waitForExistence(timeout: 5), "Missing tab: \(tab)")
        }
        XCTAssertEqual(app.tabBars.buttons.count, 5)
        XCTAssertFalse(app.tabBars.buttons["Settings"].exists)
        app.buttons["Settings"].tap()
        XCTAssertTrue(element(withIdentifier: "settings-screen", in: app).waitForExistence(timeout: 5))
    }

    func testManualQualitativeGoalSetupAndManagement() {
        let app = launch()
        app.tabBars.buttons["Goals"].tap()
        app.buttons["add-goal-button"].tap()
        app.buttons["domain-option-nutrition"].tap()
        app.buttons["Continue"].tap()
        app.buttons["intent-option-balancedMeals"].tap()
        app.buttons["Continue"].tap()
        app.buttons["tracking-qualitative"].tap()
        app.buttons["Continue"].tap()
        app.buttons["source-manual"].tap()
        app.buttons["Continue"].tap()
        XCTAssertTrue(element(withIdentifier: "goal-review", in: app).waitForExistence(timeout: 5))
        app.buttons["Save goal"].tap()
        XCTAssertTrue(app.buttons["goal-row-nutrition"].waitForExistence(timeout: 5))
        app.buttons["goal-row-nutrition"].tap()
        XCTAssertTrue(app.buttons["goal-check-in"].waitForExistence(timeout: 5))
        XCTAssertTrue(app.buttons["goal-pause-resume"].exists)
        XCTAssertTrue(app.buttons["goal-remove"].exists)
    }

    func testAppleHealthOptionFailsClosedToManual() {
        let app = launch()
        app.tabBars.buttons["Goals"].tap()
        app.buttons["add-goal-button"].tap()
        app.buttons["domain-option-sleep"].tap()
        app.buttons["Continue"].tap()
        app.buttons["intent-option-monitorSleep"].tap()
        app.buttons["Continue"].tap()
        app.buttons["Continue"].tap()
        app.buttons["source-apple-health"].tap()
        XCTAssertTrue(app.alerts["Apple Health is not enabled"].waitForExistence(timeout: 5))
        app.alerts.buttons["Use manual check-ins"].tap()
        XCTAssertTrue(app.buttons["source-manual"].isSelected)
    }

    func testTraditionalChineseNavigationAndSafetyBoundary() {
        let app = launch(language: "zh-Hant", locale: "zh_TW")
        for tab in ["今日", "活動", "營養", "睡眠", "目標"] {
            XCTAssertTrue(app.tabBars.buttons[tab].waitForExistence(timeout: 5), "Missing zh-Hant tab: \(tab)")
        }
        XCTAssertTrue(element(withIdentifier: "wellness-boundary", in: app).waitForExistence(timeout: 5))
    }

    func testNeutralEdgeFixturesAreAddressable() {
        for edge in ["healthAccessDenied", "unsupportedDevice", "staleData", "partialWeek", "travelTimeChange", "safetySupport"] {
            let app = launch(edge: edge)
            XCTAssertTrue(element(withIdentifier: "edge-state-\(edge)", in: app).waitForExistence(timeout: 5))
            app.terminate()
        }
    }
}
