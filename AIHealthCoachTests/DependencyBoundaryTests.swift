import XCTest
@testable import AIHealthCoach

final class DependencyBoundaryTests: XCTestCase {
    func testApprovedDestinationOrderAndSymbols() {
        XCTAssertEqual(AppDestination.allCases, [.today, .activity, .goals, .nutrition, .sleep])
        XCTAssertEqual(AppDestination.allCases.map(\.symbol), ["sun.max", "figure.run", "target", "fork.knife", "moon.zzz"])
    }

    func testApprovedEdgeStateSelectorsAreStable() {
        XCTAssertEqual(
            GoalEdgeState.allCases.map(\.rawValue),
            ["none", "empty", "loading", "error", "offline", "denied", "stale", "conflicting"]
        )
    }

    func testTodayDashboardHasEveryApprovedDeterministicFixture() {
        XCTAssertEqual(TodayFixture.allCases.count, 32)
        XCTAssertEqual(
            TodayFixture.allCases.map(\.rawValue),
            ["morning-default", "daytime-progress", "evening-completed", "evening-not-completed",
             "why-sufficient", "why-partial", "checkin-unset", "checkin-selected", "checkin-saved", "checkin-edited",
             "context-adjustment", "conservative-override", "baseline-building", "insufficient-missing", "stale",
             "contradictory", "anomalous", "user-device-conflict", "offline-cached", "loading-prior-safe", "error",
             "ai-disabled", "kill-switch", "health-unavailable", "access-review", "no-priorities",
             "more-than-three-priorities", "production-ambiguous", "dst-timezone", "nutrition-collapsed",
             "nutrition-expanded", "nutrition-saved"]
        )
    }

    func testTodayConservativeStateClassificationFailsClosed() {
        let limited = TodayFixture.allCases.filter(\.isLimited)
        XCTAssertEqual(limited.count, 14)
        let requiredConservative: [TodayFixture] = [.stale, .contradictory, .anomalous, .userDeviceConflict, .productionAmbiguous]
        XCTAssertTrue(requiredConservative.allSatisfy(\.isLimited))
        XCTAssertFalse(TodayFixture.morningDefault.isLimited)
    }

    func testCheckInChoicesAreCompleteAndConservativeValuesRemainAddressable() {
        XCTAssertEqual(CheckInEnergy.allCases.map(\.rawValue), ["notSet", "low", "okay", "high"])
        XCTAssertEqual(CheckInSoreness.allCases.map(\.rawValue), ["notSet", "none", "some", "aLot"])
        XCTAssertEqual(CheckInStress.allCases.map(\.rawValue), ["notSet", "low", "medium", "high"])
    }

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
        await assertThrows(FeatureUnavailable.healthKitIntegration) {
            try await UnavailableHealthIntegration().confirmAvailable(for: .activity)
        }
        await assertThrows(FeatureUnavailable.goalStore) {
            try await UnavailableGoalStore().save(LifestyleGoal(
                id: UUID(), domain: .activity, intent: .moveMore,
                trackingMode: .qualitative, optionalTarget: nil,
                source: .manual, status: .active, checkInCount: 0, resumeDate: nil
            ))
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

    func testGoalStoreSupportsDeterministicSaveUpdateAndRemove() async throws {
        let store = InMemoryGoalStore(seed: [])
        var goal = LifestyleGoal.syntheticActivity
        try await store.save(goal)
        let saved = try await store.goals()
        XCTAssertEqual(saved, [goal])

        goal.status = .paused
        try await store.save(goal)
        let paused = try await store.goals()
        XCTAssertEqual(paused.first?.status, .paused)

        try await store.remove(id: goal.id)
        let removed = try await store.goals()
        XCTAssertTrue(removed.isEmpty)
    }

    func testEveryDomainHasApprovedPlainLanguageIntents() {
        for domain in GoalDomain.allCases {
            XCTAssertGreaterThanOrEqual(GoalIntent.values(for: domain).count, 3)
        }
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
