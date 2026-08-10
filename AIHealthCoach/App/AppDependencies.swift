import Foundation

struct AppDependencies: Sendable {
    let healthData: any HealthDataClient
    let recommendations: any RecommendationClient
    let meals: any MealRecordStore
    let settings: any SettingsStore
    let goals: any GoalStore
    let healthIntegration: any HealthIntegrationAvailability

    static func live() -> Self {
        #if SYNTHETIC_FIXTURES
        return Self(
            healthData: SyntheticHealthDataClient(),
            recommendations: SyntheticRecommendationClient(),
            meals: SyntheticMealRecordStore(),
            settings: InMemorySettingsStore(),
            goals: InMemoryGoalStore(),
            healthIntegration: UnavailableHealthIntegration()
        )
        #else
        return Self(
            healthData: UnavailableHealthDataClient(),
            recommendations: UnavailableRecommendationClient(),
            meals: UnavailableMealRecordStore(),
            settings: UnavailableSettingsStore(),
            goals: UnavailableGoalStore(),
            healthIntegration: UnavailableHealthIntegration()
        )
        #endif
    }
}

struct UnavailableGoalStore: GoalStore {
    func goals() async throws -> [LifestyleGoal] { [] }
    func save(_ goal: LifestyleGoal) async throws { throw FeatureUnavailable.goalStore }
    func remove(id: UUID) async throws { throw FeatureUnavailable.goalStore }
}
