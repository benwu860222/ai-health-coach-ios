import Foundation

enum FeatureUnavailable: Error, Equatable, Sendable {
    case healthData
    case recommendations
    case mealRecords
    case settings
}

enum DataSufficiency: String, Sendable {
    case limited
    case sufficient

    var localizationKey: String {
        switch self {
        case .limited: "sufficiency.limited"
        case .sufficient: "sufficiency.sufficient"
        }
    }
}

struct RecoverySnapshot: Equatable, Sendable, Identifiable {
    let id: UUID
    let score: Int
    let statusKey: String
    let sufficiency: DataSufficiency
    let freshnessKey: String
    let contributorKeys: [String]
}

struct DailyRecommendation: Equatable, Sendable, Identifiable {
    let id: UUID
    let titleKey: String
    let reasonKey: String
    let durationKey: String
    let intensityKey: String
}

struct MealRecord: Equatable, Sendable, Identifiable {
    let id: UUID
    let fixtureAssetName: String
    let mealTypeKey: String
    let recordedAt: Date
}

struct AppSettings: Equatable, Sendable {
    var adultEligibilityConfirmed: Bool
    var hasCompletedOnboarding: Bool
}
