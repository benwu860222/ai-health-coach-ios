import XCTest

final class AppShellUITests: XCTestCase {
    override func setUpWithError() throws {
        continueAfterFailure = false
    }

    func testApprovedNavigationBoundariesAndSyntheticLabel() {
        let app = XCUIApplication()
        app.launchArguments += ["-AppleLanguages", "(en)", "-AppleLocale", "en_US"]
        app.launch()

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

        app.tabBars.buttons["Settings"].tap()
        XCTAssertTrue(app.buttons["Review onboarding boundary"].waitForExistence(timeout: 5))
    }

    func testTraditionalChineseNavigationHasNoEnglishFallback() {
        let app = XCUIApplication()
        app.launchArguments += ["-AppleLanguages", "(zh-Hant)", "-AppleLocale", "zh_TW"]
        app.launch()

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
