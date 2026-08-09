import XCTest

final class AppShellUITests: XCTestCase {
    override func setUpWithError() throws {
        continueAfterFailure = false
    }

    #if PRODUCTION
    func testProductionFailsClosedAfterOnboarding() {
        let app = XCUIApplication()
        app.launchArguments += ["-AppleLanguages", "(en)", "-AppleLocale", "en_US"]
        app.launch()

        completeOnboarding(in: app, button: "Continue")

        XCTAssertTrue(app.descendants(matching: .any)["feature-unavailable"].waitForExistence(timeout: 5))
        XCTAssertFalse(app.descendants(matching: .any)["synthetic-data-banner"].exists)
        XCTAssertFalse(app.descendants(matching: .any)["recovery-card"].exists)

        for tab in ["Health", "Meals", "Guidance"] {
            app.tabBars.buttons[tab].tap()
            XCTAssertTrue(
                app.descendants(matching: .any)["feature-unavailable"].waitForExistence(timeout: 5),
                "Production did not fail closed on \(tab)"
            )
            XCTAssertFalse(app.descendants(matching: .any)["synthetic-data-banner"].exists)
        }

        app.tabBars.buttons["Settings"].tap()
        XCTAssertTrue(app.buttons["Review onboarding boundary"].waitForExistence(timeout: 5))
        XCTAssertFalse(app.descendants(matching: .any)["synthetic-data-banner"].exists)
    }
    #else
    func testFreshInstallCompletesOnboardingAndShowsApprovedNavigation() {
        let app = XCUIApplication()
        app.launchArguments += ["-AppleLanguages", "(en)", "-AppleLocale", "en_US"]
        app.launch()

        XCTAssertTrue(app.staticTexts["Your daily wellness overview"].waitForExistence(timeout: 5))
        XCTAssertTrue(app.staticTexts["Uses no personal data and requests no permission"].exists)
        XCTAssertFalse(app.tabBars.firstMatch.exists)
        completeOnboarding(in: app, button: "Continue")

        XCTAssertTrue(app.tabBars.buttons["Today"].waitForExistence(timeout: 5))
        app.tabBars.buttons["Today"].tap()
        XCTAssertTrue(app.descendants(matching: .any)["synthetic-data-banner"].waitForExistence(timeout: 5))
        let recoveryCard = app.descendants(matching: .any)["recovery-card"]
        XCTAssertTrue(recoveryCard.waitForExistence(timeout: 5))
        assertAccessibilityLabel(
            recoveryCard.label,
            contains: [
                "Synthetic recovery example", "68", "Steady", "Data sufficiency", "Limited data",
                "Fixture date: fixed preview", "Synthetic sleep: near the fixture target",
                "Synthetic HRV: near the fixture baseline"
            ]
        )

        for tab in ["Health", "Meals", "Guidance", "Settings"] {
            XCTAssertTrue(app.tabBars.buttons[tab].exists, "Missing approved boundary: \(tab)")
        }

        app.tabBars.buttons["Health"].tap()
        XCTAssertTrue(app.staticTexts["All preview data is synthetic"].waitForExistence(timeout: 5))
        app.tabBars.buttons["Meals"].tap()
        XCTAssertTrue(app.staticTexts["Repository-owned illustration; no photo was captured or saved."].waitForExistence(timeout: 5))
        app.tabBars.buttons["Guidance"].tap()
        XCTAssertTrue(app.staticTexts["Choose a steady session"].waitForExistence(timeout: 5))
        app.tabBars.buttons["Settings"].tap()
        XCTAssertTrue(app.buttons["Review onboarding boundary"].waitForExistence(timeout: 5))
    }

    func testTraditionalChineseNavigationHasNoEnglishFallback() {
        let app = XCUIApplication()
        app.launchArguments += ["-AppleLanguages", "(zh-Hant)", "-AppleLocale", "zh_TW"]
        app.launch()

        XCTAssertTrue(app.staticTexts["你的每日生活方式摘要"].waitForExistence(timeout: 5))
        completeOnboarding(in: app, button: "繼續")

        for tab in ["今日", "健康", "餐點", "活動建議", "設定"] {
            XCTAssertTrue(app.tabBars.buttons[tab].waitForExistence(timeout: 5), "Missing zh-Hant tab: \(tab)")
        }

        let recoveryCard = app.descendants(matching: .any)["recovery-card"]
        XCTAssertTrue(recoveryCard.waitForExistence(timeout: 5))
        assertAccessibilityLabel(
            recoveryCard.label,
            contains: [
                "合成恢復分數範例", "68", "穩定進行", "資料充分度", "資料有限",
                "固定的測試預覽日期", "合成睡眠：接近測試目標", "合成 HRV：接近測試基線"
            ]
        )
    }

    func testOnboardingReviewReturnsToSelectedSettingsTab() {
        let app = XCUIApplication()
        app.launchArguments += ["-AppleLanguages", "(en)", "-AppleLocale", "en_US"]
        app.launch()
        completeOnboarding(in: app, button: "Continue")

        app.tabBars.buttons["Settings"].tap()
        app.buttons["Review onboarding boundary"].tap()
        XCTAssertTrue(app.staticTexts["Your daily wellness overview"].waitForExistence(timeout: 5))
        app.buttons["Done"].tap()

        XCTAssertTrue(app.tabBars.buttons["Settings"].isSelected)
        XCTAssertTrue(app.buttons["Review onboarding boundary"].waitForExistence(timeout: 5))
    }

    func testLargestAccessibilityTextKeepsPrimaryFlowReachable() {
        let app = XCUIApplication()
        app.launchArguments += [
            "-AppleLanguages", "(en)", "-AppleLocale", "en_US",
            "-UIPreferredContentSizeCategoryName", "UICTContentSizeCategoryAccessibilityExtraExtraExtraLarge"
        ]
        app.launch()

        XCTAssertTrue(app.buttons["Continue"].waitForExistence(timeout: 5))
        app.buttons["Continue"].tap()
        XCTAssertTrue(app.tabBars.buttons["Today"].waitForExistence(timeout: 5))
        XCTAssertTrue(app.descendants(matching: .any)["recovery-card"].waitForExistence(timeout: 5))
    }
    #endif

    private func completeOnboarding(in app: XCUIApplication, button: String) {
        XCTAssertTrue(app.buttons[button].waitForExistence(timeout: 5))
        app.buttons[button].tap()
        XCTAssertTrue(app.tabBars.firstMatch.waitForExistence(timeout: 5))
    }

    private func assertAccessibilityLabel(
        _ label: String,
        contains expectedSegments: [String],
        file: StaticString = #filePath,
        line: UInt = #line
    ) {
        for segment in expectedSegments {
            XCTAssertTrue(
                label.localizedStandardContains(segment),
                "Recovery VoiceOver label is missing '\(segment)'. Actual: '\(label)'",
                file: file,
                line: line
            )
        }
    }
}
