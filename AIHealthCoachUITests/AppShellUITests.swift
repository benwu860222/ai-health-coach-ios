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
        XCTAssertTrue(app.descendants(matching: .any)["recovery-card"].exists)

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
    }
}
