import XCTest

final class AppShellUITests: XCTestCase {
    override func setUpWithError() throws { continueAfterFailure = false }

    private func launch(language: String = "en", locale: String = "en_US", appearance: String? = nil, edge: String? = nil) -> XCUIApplication {
        let app = XCUIApplication()
        app.launchArguments += ["-AppleLanguages", "(\(language))", "-AppleLocale", locale]
        if let appearance { app.launchArguments += ["-AppleInterfaceStyle", appearance] }
        if let edge { app.launchArguments += ["-AHCEdgeState", edge] }
        app.launch()
        return app
    }

    private func element(withIdentifier identifier: String, in app: XCUIApplication) -> XCUIElement {
        app.descendants(matching: .any).matching(identifier: identifier).firstMatch
    }

    func testFiveDestinationIAAndSettingsToolbar() {
        let app = launch()
        let expectedOrder = ["Today", "Activity", "Goals", "Nutrition", "Sleep"]
        for tab in expectedOrder {
            XCTAssertTrue(app.tabBars.buttons[tab].waitForExistence(timeout: 5), "Missing tab: \(tab)")
        }
        XCTAssertEqual(app.tabBars.buttons.count, 5)
        XCTAssertEqual((0..<5).map { app.tabBars.buttons.element(boundBy: $0).label }, expectedOrder)
        XCTAssertFalse(app.tabBars.buttons["Settings"].exists)
        app.tabBars.buttons["Goals"].tap()
        XCTAssertTrue(app.tabBars.buttons["Goals"].isSelected)
        XCTAssertTrue(element(withIdentifier: "add-goal-button", in: app).waitForExistence(timeout: 5))
    }

    func testSettingsOpensAndReturnsToEveryOrigin() {
        let app = launch()
        for (label, identifier) in [
            ("Today", "today"), ("Activity", "activity"), ("Goals", "goals"),
            ("Nutrition", "nutrition"), ("Sleep", "sleep")
        ] {
            app.tabBars.buttons[label].tap()
            XCTAssertTrue(app.tabBars.buttons[label].isSelected)
            let settings = element(withIdentifier: "settings-toolbar-button-\(identifier)", in: app)
            XCTAssertTrue(settings.waitForExistence(timeout: 5), "Missing Settings from \(label)")
            settings.tap()
            XCTAssertTrue(element(withIdentifier: "settings-screen", in: app).waitForExistence(timeout: 5))
            XCTAssertTrue(app.buttons["Done"].waitForExistence(timeout: 5))
            app.buttons["Done"].tap()
            XCTAssertTrue(app.tabBars.buttons[label].waitForExistence(timeout: 5))
            XCTAssertTrue(app.tabBars.buttons[label].isSelected, "Settings changed origin \(label)")
        }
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
        let expectedOrder = ["今日", "活動", "目標", "營養", "睡眠"]
        for tab in expectedOrder {
            XCTAssertTrue(app.tabBars.buttons[tab].waitForExistence(timeout: 5), "Missing zh-Hant tab: \(tab)")
        }
        XCTAssertEqual((0..<5).map { app.tabBars.buttons.element(boundBy: $0).label }, expectedOrder)
        app.tabBars.buttons["睡眠"].tap()
        element(withIdentifier: "settings-toolbar-button-sleep", in: app).tap()
        XCTAssertTrue(app.buttons["完成"].waitForExistence(timeout: 5))
        app.buttons["完成"].tap()
        XCTAssertTrue(app.tabBars.buttons["睡眠"].isSelected)
        XCTAssertTrue(element(withIdentifier: "wellness-boundary", in: app).waitForExistence(timeout: 5))
    }

    func testNeutralEdgeFixturesAreAddressable() {
        for edge in ["empty", "loading", "error", "offline", "denied", "stale", "conflicting"] {
            let app = launch(edge: edge)
            XCTAssertTrue(element(withIdentifier: "edge-state-\(edge)", in: app).waitForExistence(timeout: 5))
            XCTAssertTrue(element(withIdentifier: "settings-toolbar-button-today", in: app).exists)
            app.terminate()
        }
    }

    func testDarkModeRetainsGlobalSettingsAndConservativeConflictState() {
        let app = launch(appearance: "Dark", edge: "conflicting")
        XCTAssertTrue(element(withIdentifier: "edge-state-conflicting", in: app).waitForExistence(timeout: 5))
        XCTAssertFalse(element(withIdentifier: "recovery-card", in: app).exists)
        let settings = element(withIdentifier: "settings-toolbar-button-today", in: app)
        settings.tap()
        XCTAssertTrue(element(withIdentifier: "settings-screen", in: app).waitForExistence(timeout: 5))
    }
}
