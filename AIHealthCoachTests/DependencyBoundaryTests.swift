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
             "ai-disabled", "kill-switch", "health-unavailable", "access-review", "no-goals",
             "more-than-three-goals", "production-ambiguous", "dst-timezone", "nutrition-collapsed",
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

    func testContextChoicesAreFixedAndNeverEscalate() {
        XCTAssertEqual(
            ContextChoice.allCases.map(\.rawValue),
            ["travel", "plannedRest", "feelingUnwell", "painInjury", "unusualFatigue", "noAdditional"]
        )
        XCTAssertTrue(ContextChoice.allCases.filter { $0 != .noAdditional }.allSatisfy(\.isConservative))
        XCTAssertFalse(ContextChoice.noAdditional.isConservative)
    }

    func testTodayObservationDestinationsAreExactAndStable() {
        XCTAssertEqual(TodayObservation.allCases.map(\.rawValue), ["sleep", "activity", "overnight"])
        XCTAssertEqual(TodayObservation.allCases.map(\.destination), [.sleep, .activity, .activity])
        XCTAssertEqual(TodayObservation.allCases.map(\.symbol), ["bed.double", "figure.walk.motion", "circle.lefthalf.filled"])
    }

    func testTodayPersonalBaselineFixturesAreCategoricalAndFailClosed() {
        XCTAssertEqual(TodayBaselineCategory.allCases.map(\.rawValue), ["below", "usual", "above"])
        XCTAssertEqual(
            TodayObservationFixture.allCases.map(\.rawValue),
            ["usual", "sleep-below", "activity-above", "missing", "stale-excluded", "unavailable"]
        )
        XCTAssertEqual(TodayObservationFixture.usual.state(for: .sleep), .category(.usual))
        XCTAssertEqual(TodayObservationFixture.sleepBelow.state(for: .sleep), .category(.below))
        XCTAssertEqual(TodayObservationFixture.activityAbove.state(for: .activity), .category(.above))
        XCTAssertNil(TodayObservationFixture.missing.state(for: .sleep).selectedCategory)
        XCTAssertNil(TodayObservationFixture.staleExcluded.state(for: .activity).selectedCategory)
        XCTAssertNil(TodayObservationFixture.unavailable.state(for: .sleep).selectedCategory)
        for fixture in TodayObservationFixture.allCases {
            XCTAssertEqual(fixture.state(for: .overnight), .mixed)
            XCTAssertNil(fixture.state(for: .overnight).selectedCategory)
        }
    }

    func testTodayLocalizationTablesHaveParityAndNoInternalKeyValues() throws {
        let repository = URL(fileURLWithPath: #filePath).deletingLastPathComponent().deletingLastPathComponent()
        let english = try localizationTable(at: repository.appendingPathComponent("AIHealthCoach/Resources/en.lproj/Localizable.strings"))
        let traditionalChinese = try localizationTable(at: repository.appendingPathComponent("AIHealthCoach/Resources/zh-Hant.lproj/Localizable.strings"))

        XCTAssertEqual(Set(english.keys), Set(traditionalChinese.keys))
        for table in [english, traditionalChinese] {
            for (key, value) in table where key.hasPrefix("today.") {
                XCTAssertFalse(TodayLocalization.containsInternalIdentifier(value), "Leaked internal identifier for \(key): \(value)")
            }
            let energyKeys: [String] = CheckInEnergy.allCases.map { "today.checkin.value.\($0.rawValue)" }
            let sorenessKeys: [String] = CheckInSoreness.allCases.map { "today.checkin.value.\($0.rawValue)" }
            let stressKeys: [String] = CheckInStress.allCases.map { "today.checkin.value.\($0.rawValue)" }
            let contextKeys: [String] = ContextChoice.allCases.map(\.localizationKey)
            let limitedKeys: [String] = TodayFixture.allCases.filter(\.isLimited).flatMap { fixture in
                ["label", "title", "detail", "plan"].map { "today.limited.\(fixture.rawValue).\($0)" }
            }
            let revisedKeys: [String] = [
                "today.plan.done", "today.plan.undo", "today.plan.context", "today.plan.why",
                "today.plan.done.accessibility", "today.plan.context.accessibility", "today.plan.why.accessibility",
                "today.context.title", "today.context.purpose", "today.context.privacy",
                "today.observation.routeUnavailable.title", "today.observation.routeUnavailable.detail",
                "today.observations.subtitle", "today.observations.baseline.note",
                "today.observation.baseline.below", "today.observation.baseline.usual", "today.observation.baseline.above",
                "today.observation.sleep.usual.detail", "today.observation.sleep.below.detail",
                "today.observation.activity.usual.detail", "today.observation.activity.above.detail",
                "today.observation.state.missing.detail", "today.observation.state.staleExcluded.detail",
                "today.observation.state.unavailable.detail", "today.observation.state.mixed.detail",
                "today.observation.sleep.usual.accessibility", "today.observation.sleep.below.accessibility",
                "today.observation.sleep.missing.accessibility", "today.observation.sleep.unavailable.accessibility",
                "today.observation.activity.usual.accessibility", "today.observation.activity.above.accessibility",
                "today.observation.activity.staleExcluded.accessibility", "today.observation.overnight.mixed.accessibility",
                "today.goals.title", "today.goals.none", "today.goals.more", "today.goals.choose",
                "today.goals.opens.accessibility", "today.goals.more.accessibility",
                "today.why.signal.used.accessibility", "today.why.signal.notUsed.accessibility"
            ]
            let required = energyKeys + sorenessKeys + stressKeys + contextKeys + limitedKeys + revisedKeys
            XCTAssertTrue(required.allSatisfy { table[$0]?.isEmpty == false }, "Missing required Today localization")
        }
    }

    private func localizationTable(at url: URL) throws -> [String: String] {
        let content = try String(contentsOf: url, encoding: .utf8)
        var result: [String: String] = [:]
        let expression = try NSRegularExpression(pattern: #"^\"([^\"]+)\"\s*=\s*\"(.*)\";$"#, options: [.anchorsMatchLines])
        let range = NSRange(content.startIndex..<content.endIndex, in: content)
        for match in expression.matches(in: content, range: range) {
            guard let keyRange = Range(match.range(at: 1), in: content), let valueRange = Range(match.range(at: 2), in: content) else { continue }
            result[String(content[keyRange])] = String(content[valueRange])
        }
        return result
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
