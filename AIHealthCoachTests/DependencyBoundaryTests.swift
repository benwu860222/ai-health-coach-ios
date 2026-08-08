import XCTest
@testable import AIHealthCoach

final class DependencyBoundaryTests: XCTestCase {
    func testUnavailableAdaptersFailClosedWithTypedErrors() async {
        await assertThrows(FeatureUnavailable.healthData) {
            _ = try await UnavailableHealthDataClient().recoverySnapshot()
        }
        await assertThrows(FeatureUnavailable.recommendations) {
            _ = try await UnavailableRecommendationClient().dailyRecommendations()
        }
        await assertThrows(FeatureUnavailable.mealRecords) {
            _ = try await UnavailableMealRecordStore().records()
        }
        await assertThrows(FeatureUnavailable.settings) {
            _ = try await UnavailableSettingsStore().settings()
        }
    }

    #if SYNTHETIC_FIXTURES
    func testSyntheticFixturesAreDeterministicAndExplicit() async throws {
        let snapshot = try await SyntheticHealthDataClient().recoverySnapshot()
        XCTAssertEqual(snapshot.id, UUID(uuidString: "10000000-0000-0000-0000-000000000001"))
        XCTAssertEqual(snapshot.score, 68)
        XCTAssertEqual(snapshot.sufficiency, .limited)

        let meals = try await SyntheticMealRecordStore().records()
        XCTAssertEqual(meals.map(\.fixtureAssetName), ["SyntheticMeal"])
        XCTAssertEqual(meals.first?.recordedAt, Date(timeIntervalSince1970: 1_700_000_000))
    }

    func testSettingsStoreHasNoGlobalMutableState() async throws {
        let first = InMemorySettingsStore()
        let second = InMemorySettingsStore()
        try await first.save(AppSettings(adultEligibilityConfirmed: false, hasCompletedOnboarding: false))
        let firstValue = try await first.settings()
        let secondValue = try await second.settings()
        XCTAssertNotEqual(firstValue, secondValue)
    }
    #endif

    func testSwiftDataBoundaryCanBeCreatedInMemory() throws {
        let container = try PersistenceContainerFactory.inMemory()
        XCTAssertTrue(container.configurations.allSatisfy(\.isStoredInMemoryOnly))
    }

    private func assertThrows<T: Error & Equatable>(
        _ expected: T,
        operation: () async throws -> Void,
        file: StaticString = #filePath,
        line: UInt = #line
    ) async {
        do {
            try await operation()
            XCTFail("Expected typed error", file: file, line: line)
        } catch let error as T {
            XCTAssertEqual(error, expected, file: file, line: line)
        } catch {
            XCTFail("Unexpected error: \(error)", file: file, line: line)
        }
    }
}
