import Foundation

protocol HealthDataClient: Sendable {
    func recoverySnapshot() async throws -> RecoverySnapshot
}

protocol RecommendationClient: Sendable {
    func dailyRecommendations() async throws -> [DailyRecommendation]
}

protocol MealRecordStore: Sendable {
    func records() async throws -> [MealRecord]
}

protocol SettingsStore: Sendable {
    func settings() async throws -> AppSettings
    func save(_ settings: AppSettings) async throws
}

protocol GoalStore: Sendable {
    func goals() async throws -> [LifestyleGoal]
    func save(_ goal: LifestyleGoal) async throws
    func remove(id: UUID) async throws
}

protocol HealthIntegrationAvailability: Sendable {
    func confirmAvailable(for domain: GoalDomain) async throws
}

struct UnavailableHealthDataClient: HealthDataClient {
    func recoverySnapshot() async throws -> RecoverySnapshot { throw FeatureUnavailable.healthData }
}

struct UnavailableRecommendationClient: RecommendationClient {
    func dailyRecommendations() async throws -> [DailyRecommendation] { throw FeatureUnavailable.recommendations }
}

struct UnavailableMealRecordStore: MealRecordStore {
    func records() async throws -> [MealRecord] { throw FeatureUnavailable.mealRecords }
}

struct UnavailableSettingsStore: SettingsStore {
    func settings() async throws -> AppSettings { throw FeatureUnavailable.settings }
    func save(_ settings: AppSettings) async throws { throw FeatureUnavailable.settings }
}

struct UnavailableHealthIntegration: HealthIntegrationAvailability {
    func confirmAvailable(for domain: GoalDomain) async throws { throw FeatureUnavailable.healthKitIntegration }
}
