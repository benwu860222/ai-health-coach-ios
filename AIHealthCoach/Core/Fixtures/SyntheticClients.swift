import Foundation

#if SYNTHETIC_FIXTURES
struct SyntheticHealthDataClient: HealthDataClient {
    func recoverySnapshot() async throws -> RecoverySnapshot {
        RecoverySnapshot(
            id: UUID(uuidString: "10000000-0000-0000-0000-000000000001")!,
            score: 68,
            statusKey: "recovery.status.steady",
            sufficiency: .limited,
            freshnessKey: "fixture.freshness",
            contributorKeys: ["fixture.contributor.sleep", "fixture.contributor.hrv"]
        )
    }
}

struct SyntheticRecommendationClient: RecommendationClient {
    func dailyRecommendations() async throws -> [DailyRecommendation] {
        [
            DailyRecommendation(
                id: UUID(uuidString: "20000000-0000-0000-0000-000000000001")!,
                titleKey: "fixture.recommendation.title",
                reasonKey: "fixture.recommendation.reason",
                durationKey: "fixture.recommendation.duration",
                intensityKey: "fixture.recommendation.intensity"
            )
        ]
    }
}

struct SyntheticMealRecordStore: MealRecordStore {
    func records() async throws -> [MealRecord] {
        [
            MealRecord(
                id: UUID(uuidString: "30000000-0000-0000-0000-000000000001")!,
                fixtureAssetName: "SyntheticMeal",
                mealTypeKey: "fixture.meal.type",
                recordedAt: Date(timeIntervalSince1970: 1_700_000_000)
            )
        ]
    }
}

actor InMemorySettingsStore: SettingsStore {
    private var value = AppSettings(adultEligibilityConfirmed: true, hasCompletedOnboarding: true)

    func settings() async throws -> AppSettings { value }
    func save(_ settings: AppSettings) async throws { value = settings }
}
#endif
