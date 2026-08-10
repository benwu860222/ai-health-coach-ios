import Foundation

enum FeatureUnavailable: Error, Equatable, Sendable {
    case healthData
    case recommendations
    case mealRecords
    case settings
    case healthKitIntegration
    case goalStore
}

enum DataSufficiency: String, Sendable {
    case limited
    case sufficient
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

enum GoalDomain: String, CaseIterable, Codable, Hashable, Identifiable, Sendable {
    case activity, nutrition, sleep
    var id: String { rawValue }
    var titleKey: String { "goal.domain.\(rawValue)" }
    var symbol: String {
        switch self { case .activity: "figure.walk"; case .nutrition: "leaf"; case .sleep: "moon.stars" }
    }
}

enum GoalIntent: String, CaseIterable, Codable, Hashable, Identifiable, Sendable {
    case moveMore, buildStrength, improveConsistency, recoverBetter
    case balancedMeals, addProduce, eatRegularly, supportTraining
    case consistentSchedule, moreSleepTime, windDown, monitorSleep

    var id: String { rawValue }
    var titleKey: String { "goal.intent.\(rawValue)" }
    var domain: GoalDomain {
        switch self {
        case .moveMore, .buildStrength, .improveConsistency, .recoverBetter: .activity
        case .balancedMeals, .addProduce, .eatRegularly, .supportTraining: .nutrition
        case .consistentSchedule, .moreSleepTime, .windDown, .monitorSleep: .sleep
        }
    }
    static func values(for domain: GoalDomain) -> [GoalIntent] { allCases.filter { $0.domain == domain } }
}

enum GoalTrackingMode: String, Codable, Hashable, Sendable { case qualitative, optionalTarget }
enum GoalDataSource: String, Codable, Hashable, Sendable { case manual, appleHealth }
enum GoalStatus: String, Codable, Hashable, Sendable { case active, paused, needsData }

struct LifestyleGoal: Identifiable, Equatable, Codable, Sendable {
    let id: UUID
    var domain: GoalDomain
    var intent: GoalIntent
    var trackingMode: GoalTrackingMode
    var optionalTarget: Int?
    var source: GoalDataSource
    var status: GoalStatus
    var checkInCount: Int
    var resumeDate: Date?
}

enum GoalEdgeState: String, CaseIterable, Identifiable, Sendable {
    case none, healthAccessDenied, unsupportedDevice, staleData, partialWeek, travelTimeChange, safetySupport
    var id: String { rawValue }
    var titleKey: String { "edge.\(rawValue).title" }
    var bodyKey: String { "edge.\(rawValue).body" }
    var symbol: String {
        switch self {
        case .none: "checkmark.circle"
        case .healthAccessDenied: "heart.slash"
        case .unsupportedDevice: "iphone.slash"
        case .staleData: "clock.badge.exclamationmark"
        case .partialWeek: "calendar.badge.clock"
        case .travelTimeChange: "globe.americas"
        case .safetySupport: "cross.case"
        }
    }
}
