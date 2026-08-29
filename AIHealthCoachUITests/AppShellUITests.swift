import XCTest

final class AppShellUITests: XCTestCase {
    override func setUpWithError() throws { continueAfterFailure = false }

    private func launch(language: String = "en", locale: String = "en_US", appearance: String? = nil, edge: String? = nil, todayFixture: String? = nil, extraArguments: [String] = []) -> XCUIApplication {
        let app = XCUIApplication()
        app.launchArguments += ["-AppleLanguages", "(\(language))", "-AppleLocale", locale]
        if let appearance { app.launchArguments += ["-AppleInterfaceStyle", appearance] }
        if let edge { app.launchArguments += ["-AHCEdgeState", edge] }
        if let todayFixture { app.launchArguments += ["-AHCTodayFixture", todayFixture] }
        app.launchArguments += extraArguments
        app.launch()
        return app
    }

    private func element(withIdentifier identifier: String, in app: XCUIApplication) -> XCUIElement {
        app.descendants(matching: .any).matching(identifier: identifier).firstMatch
    }

    private func attachScreenshot(_ name: String, of app: XCUIApplication) {
        let attachment = XCTAttachment(screenshot: app.screenshot())
        attachment.name = name
        attachment.lifetime = .keepAlways
        add(attachment)
    }

    private func reveal(_ target: XCUIElement, in scrollContainer: XCUIElement, maxSwipes: Int = 3) {
        XCTAssertTrue(target.exists, "Missing element before scroll: \(target)")
        for _ in 0..<maxSwipes where !target.isHittable {
            scrollContainer.swipeUp(velocity: .slow)
        }
        XCTAssertTrue(target.isHittable, "Element did not become hittable after bounded scrolling: \(target)")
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
            element(withIdentifier: "settings-done-button", in: app).tap()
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
        attachScreenshot("today-fail-closed-dark", of: app)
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
        attachScreenshot("today-normal-en", of: app)
    }

    func testTodayCheckInWhyAndCompletionWorkflows() {
        let app = launch(todayFixture: "morning-default")
        element(withIdentifier: "today-checkin", in: app).tap()
        XCTAssertTrue(element(withIdentifier: "today-checkin-sheet", in: app).waitForExistence(timeout: 5))
        app.buttons["Cancel"].tap()
        app.buttons["Why this plan"].tap()
        XCTAssertTrue(element(withIdentifier: "why-plan-sheet", in: app).waitForExistence(timeout: 5))
        XCTAssertTrue(element(withIdentifier: "why-confidence", in: app).label.localizedCaseInsensitiveContains("not medical accuracy"))
        app.navigationBars.buttons["Done"].tap()
        app.buttons["Done"].tap()
        XCTAssertTrue(app.buttons["Undo"].waitForExistence(timeout: 5))
    }

    func testTodayConservativeAndFailClosedFixturesAreAddressable() {
        for fixture in ["stale", "contradictory", "anomalous", "user-device-conflict", "offline-cached", "production-ambiguous"] {
            let app = launch(todayFixture: fixture)
            let state = element(withIdentifier: "today-limited-\(fixture)", in: app)
            XCTAssertTrue(state.waitForExistence(timeout: 5), "Missing Today fixture: \(fixture)")
            XCTAssertFalse(state.label.isEmpty)
            XCTAssertFalse(app.staticTexts.matching(NSPredicate(format: "label MATCHES %@", "^[0-9]{1,3}$")).firstMatch.exists)
            if fixture == "stale" {
                app.buttons["Adapt plan"].tap()
                XCTAssertTrue(element(withIdentifier: "context-sheet", in: app).waitForExistence(timeout: 5))
                app.buttons["Cancel"].tap()
            }
            if fixture == "production-ambiguous" {
                attachScreenshot("today-fail-closed-production-ambiguous", of: app)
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
        attachScreenshot("today-nutrition-zh-Hant-dark-AX5", of: app)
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
        app.buttons["Adapt plan"].tap()
        XCTAssertTrue(element(withIdentifier: "context-sheet", in: app).waitForExistence(timeout: 5))
        let purpose = "Choose a circumstance affecting today's activity. It may keep or reduce today's plan intensity; it can never increase it."
        XCTAssertTrue(app.staticTexts.matching(NSPredicate(format: "label == %@", purpose)).firstMatch.exists)
        let identifiers = ["travel", "plannedRest", "feelingUnwell", "painInjury", "unusualFatigue", "noAdditional"]
        for identifier in identifiers {
            XCTAssertTrue(element(withIdentifier: "context-option-\(identifier)", in: app).exists)
        }
        XCTAssertFalse(app.textFields.firstMatch.exists)
        XCTAssertFalse(app.textViews.firstMatch.exists)
        element(withIdentifier: "context-option-painInjury", in: app).tap()
        let apply = element(withIdentifier: "context-apply", in: app)
        reveal(apply, in: element(withIdentifier: "context-sheet", in: app))
        apply.tap()
        XCTAssertTrue(element(withIdentifier: "conservative-override-sheet", in: app).waitForExistence(timeout: 5))
        XCTAssertTrue(app.staticTexts["This context can only lower today's intensity."].exists)
        attachScreenshot("today-pain-injury-conservative-override", of: app)
    }

    func testTodayGoalsTerminologyAndNavigation() {
        let app = launch(todayFixture: "no-goals")
        XCTAssertTrue(app.staticTexts["Your Goals"].waitForExistence(timeout: 5))
        XCTAssertTrue(app.staticTexts["No Goals yet"].exists)
        while !element(withIdentifier: "today-choose-goal", in: app).isHittable { app.swipeUp() }
        element(withIdentifier: "today-choose-goal", in: app).tap()
        XCTAssertTrue(app.tabBars.buttons["Goals"].isSelected)
    }

    func testTodayPlanActionsAreCompactHorizontalAndReflowAtAX5() {
        let app = launch(todayFixture: "morning-default", extraArguments: ["-UIPreferredContentSizeCategoryName", "UICTContentSizeCategoryL"])
        let done = element(withIdentifier: "today-plan-completion", in: app)
        let adapt = element(withIdentifier: "today-plan-context", in: app)
        let why = element(withIdentifier: "today-plan-why", in: app)
        XCTAssertTrue(done.waitForExistence(timeout: 5))
        XCTAssertTrue(adapt.exists)
        XCTAssertTrue(why.exists)
        XCTAssertEqual(done.frame.midY, adapt.frame.midY, accuracy: 2)
        XCTAssertEqual(adapt.frame.midY, why.frame.midY, accuracy: 2)
        XCTAssertEqual(done.frame.width, adapt.frame.width, accuracy: 2)
        XCTAssertGreaterThanOrEqual(done.frame.height, 44)
        XCTAssertEqual(why.label, "Why this plan")
        app.terminate()

        let axApp = launch(todayFixture: "morning-default", extraArguments: ["-UIPreferredContentSizeCategoryName", "UICTContentSizeCategoryAccessibilityXXXL"])
        let axDone = element(withIdentifier: "today-plan-completion", in: axApp)
        let axAdapt = element(withIdentifier: "today-plan-context", in: axApp)
        let axWhy = element(withIdentifier: "today-plan-why", in: axApp)
        XCTAssertTrue(axDone.waitForExistence(timeout: 5))
        XCTAssertLessThan(axDone.frame.maxY, axAdapt.frame.minY)
        XCTAssertLessThan(axAdapt.frame.maxY, axWhy.frame.minY)
        XCTAssertEqual(axDone.frame.width, axAdapt.frame.width, accuracy: 2)
    }

    func testTodayObservationRowsExposeAndOpenExactDestinations() {
        let app = launch(todayFixture: "morning-default")
        element(withIdentifier: "today-plan-completion", in: app).tap()
        let sleep = element(withIdentifier: "observation-sleep", in: app)
        while !sleep.isHittable { app.swipeUp() }
        XCTAssertTrue(sleep.label.localizedCaseInsensitiveContains("opens Sleep"))
        sleep.tap()
        XCTAssertTrue(app.tabBars.buttons["Sleep"].isSelected)
        app.tabBars.buttons["Today"].tap()
        XCTAssertTrue(app.buttons["Undo"].exists, "Today in-session completion state must survive route return")
        let activity = element(withIdentifier: "observation-activity", in: app)
        while !activity.isHittable { app.swipeUp() }
        XCTAssertTrue(activity.label.localizedCaseInsensitiveContains("opens Activity"))
        activity.tap()
        XCTAssertTrue(app.tabBars.buttons["Activity"].isSelected)
        app.tabBars.buttons["Today"].tap()
        let overnight = element(withIdentifier: "observation-overnight", in: app)
        while !overnight.isHittable { app.swipeUp() }
        XCTAssertTrue(overnight.label.localizedCaseInsensitiveContains("opens Activity"))
        XCTAssertTrue(overnight.label.localizedCaseInsensitiveContains("not placed on the baseline strip"))
        overnight.tap()
        XCTAssertTrue(app.tabBars.buttons["Activity"].isSelected)
    }

    func testTodayPersonalBaselineCategoriesHaveOneSelectedStateInBothLocales() {
        for (language, locale, usual, noDistance) in [
            ("en", "en_US", "Usual range", "no numeric distance"),
            ("zh-Hant", "zh_TW", "平常範圍", "不代表數字距離")
        ] {
            let app = launch(language: language, locale: locale, todayFixture: "morning-default", extraArguments: ["-AHCObservationFixture", "usual"])
            let sleep = element(withIdentifier: "observation-sleep", in: app)
            while !sleep.isHittable { app.swipeUp() }
            let activity = element(withIdentifier: "observation-activity", in: app)
            XCTAssertTrue(sleep.label.localizedCaseInsensitiveContains(usual))
            XCTAssertTrue(sleep.label.localizedCaseInsensitiveContains(noDistance))
            XCTAssertTrue(activity.label.localizedCaseInsensitiveContains(usual))
            XCTAssertEqual(app.descendants(matching: .any).matching(identifier: "observation-sleep").count, 1)
            XCTAssertEqual(app.descendants(matching: .any).matching(identifier: "observation-activity").count, 1)
            app.terminate()
        }
    }

    func testTodayPersonalBaselineVariantsAndNoMarkerStatesFailClosed() {
        for (fixture, rowIdentifier, expected) in [
            ("sleep-below", "observation-sleep", "Below usual"),
            ("activity-above", "observation-activity", "Above usual"),
            ("missing", "observation-sleep", "no current marker"),
            ("stale-excluded", "observation-activity", "no current marker"),
            ("unavailable", "observation-sleep", "no current marker")
        ] {
            let app = launch(todayFixture: "morning-default", extraArguments: ["-AHCObservationFixture", fixture])
            let row = element(withIdentifier: rowIdentifier, in: app)
            while !row.isHittable { app.swipeUp() }
            XCTAssertTrue(row.label.localizedCaseInsensitiveContains(expected), "Unexpected \(fixture) semantics: \(row.label)")
            if expected == "no current marker" {
                XCTAssertFalse(row.label.localizedCaseInsensitiveContains("selected"))
            }
            let overnight = element(withIdentifier: "observation-overnight", in: app)
            XCTAssertTrue(overnight.label.localizedCaseInsensitiveContains("not placed on the baseline strip"))
            app.terminate()
        }
    }

    func testTodayPersonalBaselineAX5PreservesRowTargetAndCategoricalMeaning() {
        let app = launch(
            language: "zh-Hant", locale: "zh_TW", todayFixture: "morning-default",
            extraArguments: ["-AHCObservationFixture", "sleep-below", "-UIPreferredContentSizeCategoryName", "UICTContentSizeCategoryAccessibilityXXXL"]
        )
        let sleep = element(withIdentifier: "observation-sleep", in: app)
        while !sleep.isHittable { app.swipeUp() }
        XCTAssertGreaterThanOrEqual(sleep.frame.height, 44)
        XCTAssertTrue(sleep.label.contains("低於平常"))
        XCTAssertTrue(sleep.label.contains("三個等同類別"))
        XCTAssertEqual(app.descendants(matching: .any).matching(identifier: "observation-sleep").count, 1)
    }

    func testTodayObservationUnavailableRouteStaysOnToday() {
        let app = launch(todayFixture: "morning-default", extraArguments: ["-AHCObservationRoutesUnavailable"])
        let sleep = element(withIdentifier: "observation-sleep", in: app)
        while !sleep.isHittable { app.swipeUp() }
        sleep.tap()
        XCTAssertTrue(app.alerts["Destination unavailable"].waitForExistence(timeout: 5))
        XCTAssertTrue(app.tabBars.buttons["Today"].isSelected)
    }

    func testTodayGoalsAreDistinctRowsAndOverflowRoutesToGoalsRoot() {
        let app = launch(todayFixture: "more-than-three-goals")
        while !element(withIdentifier: "today-goal-0", in: app).isHittable { app.swipeUp() }
        XCTAssertTrue(element(withIdentifier: "today-goal-0", in: app).exists)
        XCTAssertTrue(element(withIdentifier: "today-goal-1", in: app).exists)
        XCTAssertTrue(element(withIdentifier: "today-goal-2", in: app).exists)
        XCTAssertTrue(element(withIdentifier: "today-more-goals", in: app).exists)
        XCTAssertFalse(app.staticTexts.matching(NSPredicate(format: "label MATCHES %@", ".*%.*")).firstMatch.exists)
        element(withIdentifier: "today-more-goals", in: app).tap()
        XCTAssertTrue(app.tabBars.buttons["Goals"].isSelected)
    }

    func testWhySignalsExposeUsedAndNotUsedSemantics() {
        let app = launch(todayFixture: "why-partial")
        let used = element(withIdentifier: "why-signal-sleep-used", in: app)
        let unavailable = element(withIdentifier: "why-signal-activity-not-used", in: app)
        XCTAssertTrue(used.waitForExistence(timeout: 5))
        XCTAssertTrue(used.label.localizedCaseInsensitiveContains("used for this plan"))
        XCTAssertTrue(unavailable.label.localizedCaseInsensitiveContains("not used for this plan"))
        XCTAssertFalse(used.label.localizedCaseInsensitiveContains("included"))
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
