import XCTest

final class AppShellUITests: XCTestCase {
    override func setUpWithError() throws { continueAfterFailure = false }

    private func launch(language: String = "en", locale: String = "en_US", appearance: String? = nil, edge: String? = nil, todayFixture: String? = nil) -> XCUIApplication {
        let app = XCUIApplication()
        app.launchArguments += ["-AppleLanguages", "(\(language))", "-AppleLocale", locale]
        if let appearance { app.launchArguments += ["-AppleInterfaceStyle", appearance] }
        if let edge { app.launchArguments += ["-AHCEdgeState", edge] }
        if let todayFixture { app.launchArguments += ["-AHCTodayFixture", todayFixture] }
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

    func testTodayDirectionCHierarchyHasOnePlanAndExplicitSignalSemantics() {
        let app = launch(todayFixture: "morning-default")
        XCTAssertTrue(element(withIdentifier: "today-status", in: app).waitForExistence(timeout: 5))
        XCTAssertEqual(app.staticTexts.matching(identifier: "TODAY'S ONE PLAN").count, 1)
        let status = element(withIdentifier: "today-status", in: app)
        XCTAssertTrue(status.label.localizedCaseInsensitiveContains("sufficiency"))
        XCTAssertTrue(status.label.localizedCaseInsensitiveContains("freshness"))
        XCTAssertTrue(status.label.localizedCaseInsensitiveContains("contributing"))
        XCTAssertTrue(element(withIdentifier: "today-checkin", in: app).exists)
    }

    func testTodayCheckInWhyAndCompletionWorkflows() {
        let app = launch(todayFixture: "morning-default")
        element(withIdentifier: "today-checkin", in: app).tap()
        XCTAssertTrue(element(withIdentifier: "today-checkin-sheet", in: app).waitForExistence(timeout: 5))
        app.buttons["Cancel"].tap()
        app.buttons["Why this plan"].tap()
        XCTAssertTrue(element(withIdentifier: "why-plan-sheet", in: app).waitForExistence(timeout: 5))
        XCTAssertTrue(element(withIdentifier: "why-confidence", in: app).label.localizedCaseInsensitiveContains("not medical accuracy"))
        app.buttons["Done"].tap()
        app.buttons["Mark done"].tap()
        XCTAssertTrue(app.buttons["Undo completion"].waitForExistence(timeout: 5))
    }

    func testTodayConservativeAndFailClosedFixturesAreAddressable() {
        for fixture in ["stale", "contradictory", "anomalous", "user-device-conflict", "offline-cached", "production-ambiguous"] {
            let app = launch(todayFixture: fixture)
            let state = element(withIdentifier: "today-limited-\(fixture)", in: app)
            XCTAssertTrue(state.waitForExistence(timeout: 5), "Missing Today fixture: \(fixture)")
            XCTAssertFalse(state.label.isEmpty)
            XCTAssertFalse(app.staticTexts.matching(NSPredicate(format: "label MATCHES %@", "^[0-9]{1,3}$")).firstMatch.exists)
            if fixture == "stale" {
                app.buttons["Update today's context"].tap()
                XCTAssertTrue(element(withIdentifier: "context-sheet", in: app).waitForExistence(timeout: 5))
                app.buttons["Cancel"].tap()
            }
            app.terminate()
        }
    }

    func testTodayTraditionalChineseDarkNutritionAndAccessibilityReflow() {
        let app = XCUIApplication()
        app.launchArguments += ["-AppleLanguages", "(zh-Hant)", "-AppleLocale", "zh_TW", "-AppleInterfaceStyle", "Dark", "-UIPreferredContentSizeCategoryName", "UICTContentSizeCategoryAccessibilityXXXL", "-AHCTodayFixture", "nutrition-expanded"]
        app.launch()
        XCTAssertTrue(element(withIdentifier: "nutrition-sheet", in: app).waitForExistence(timeout: 5))
        XCTAssertTrue(app.navigationBars["營養回報"].exists)
        app.swipeUp()
        app.swipeUp()
        XCTAssertTrue(element(withIdentifier: "nutrition-not-today", in: app).waitForExistence(timeout: 5))
    }

    func testTodayCheckInUsesAtomicNativeMenuRows() {
        let app = launch(todayFixture: "morning-default")
        element(withIdentifier: "today-checkin", in: app).tap()
        let energy = element(withIdentifier: "checkin-menu-energy", in: app)
        let soreness = element(withIdentifier: "checkin-menu-soreness", in: app)
        let stress = element(withIdentifier: "checkin-menu-stress", in: app)
        XCTAssertTrue(energy.waitForExistence(timeout: 5))
        XCTAssertTrue(soreness.exists)
        XCTAssertTrue(stress.exists)
        XCTAssertTrue(energy.label.localizedCaseInsensitiveContains("Not set"))

        energy.tap()
        app.buttons["Low"].tap()
        XCTAssertTrue(energy.label.localizedCaseInsensitiveContains("Low"))
        app.buttons["Cancel"].tap()

        element(withIdentifier: "today-checkin", in: app).tap()
        let reopenedEnergy = element(withIdentifier: "checkin-menu-energy", in: app)
        XCTAssertTrue(reopenedEnergy.label.localizedCaseInsensitiveContains("Not set"), "Dismissal must discard staged values")
        reopenedEnergy.tap()
        app.buttons["Low"].tap()
        element(withIdentifier: "checkin-save", in: app).tap()

        element(withIdentifier: "today-checkin", in: app).tap()
        XCTAssertTrue(element(withIdentifier: "checkin-menu-energy", in: app).label.localizedCaseInsensitiveContains("Low"), "Save must commit the staged values")
    }

    func testTodayContextIsPurposeFirstFixedChoiceAndNeverShowsAdjust() {
        let app = launch(todayFixture: "morning-default")
        XCTAssertFalse(app.buttons["Adjust"].exists)
        app.buttons["Update today's context"].tap()
        XCTAssertTrue(element(withIdentifier: "context-sheet", in: app).waitForExistence(timeout: 5))
        let purpose = "Tell us about circumstances affecting today's activity. Your selection may keep or reduce today's plan intensity; it can never increase it."
        XCTAssertTrue(app.staticTexts.matching(NSPredicate(format: "label == %@", purpose)).firstMatch.exists)
        let identifiers = ["travel", "plannedRest", "feelingUnwell", "painInjury", "unusualFatigue", "noAdditional"]
        for identifier in identifiers {
            XCTAssertTrue(element(withIdentifier: "context-option-\(identifier)", in: app).exists)
        }
        XCTAssertFalse(app.textFields.firstMatch.exists)
        XCTAssertFalse(app.textViews.firstMatch.exists)
        element(withIdentifier: "context-option-painInjury", in: app).tap()
        app.swipeUp()
        app.buttons["Apply"].tap()
        XCTAssertTrue(element(withIdentifier: "conservative-override-sheet", in: app).waitForExistence(timeout: 5))
    }

    func testTodayGoalsTerminologyAndNavigation() {
        let app = launch(todayFixture: "no-goals")
        XCTAssertTrue(app.staticTexts["Your Goals"].waitForExistence(timeout: 5))
        XCTAssertTrue(app.staticTexts["No Goals yet"].exists)
        while !element(withIdentifier: "today-review-goals", in: app).isHittable { app.swipeUp() }
        element(withIdentifier: "today-review-goals", in: app).tap()
        XCTAssertTrue(app.tabBars.buttons["Goals"].isSelected)
    }

    func testTodayVisibleOutputNeverLeaksInternalLocalizationKeysInBothLocales() {
        for (language, locale) in [("en", "en_US"), ("zh-Hant", "zh_TW")] {
            for fixture in ["morning-default", "stale", "production-ambiguous", "no-goals"] {
                let app = launch(language: language, locale: locale, todayFixture: fixture)
                XCTAssertTrue(element(withIdentifier: "settings-toolbar-button-today", in: app).waitForExistence(timeout: 5))
                for element in app.descendants(matching: .any).allElementsBoundByIndex where !element.label.isEmpty {
                    let leaked = element.label.range(
                        of: #"\b(?:today|nav|fixture)\.[A-Za-z0-9_-]+"#,
                        options: [.regularExpression, .caseInsensitive]
                    ) != nil
                    XCTAssertFalse(leaked, "Internal key leaked: \(element.label)")
                }
                app.terminate()
            }
        }
    }
}
