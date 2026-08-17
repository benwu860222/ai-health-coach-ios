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

enum TodayFixture: String, CaseIterable, Identifiable, Sendable {
    case morningDefault = "morning-default"
    case daytimeProgress = "daytime-progress"
    case eveningCompleted = "evening-completed"
    case eveningNotCompleted = "evening-not-completed"
    case whySufficient = "why-sufficient"
    case whyPartial = "why-partial"
    case checkinUnset = "checkin-unset"
    case checkinSelected = "checkin-selected"
    case checkinSaved = "checkin-saved"
    case checkinEdited = "checkin-edited"
    case contextAdjustment = "context-adjustment"
    case conservativeOverride = "conservative-override"
    case baselineBuilding = "baseline-building"
    case insufficientMissing = "insufficient-missing"
    case stale
    case contradictory
    case anomalous
    case userDeviceConflict = "user-device-conflict"
    case offlineCached = "offline-cached"
    case loadingPriorSafe = "loading-prior-safe"
    case error
    case aiDisabled = "ai-disabled"
    case killSwitch = "kill-switch"
    case healthUnavailable = "health-unavailable"
    case accessReview = "access-review"
    case noPriorities = "no-priorities"
    case moreThanThree = "more-than-three-priorities"
    case productionAmbiguous = "production-ambiguous"
    case dstTimezone = "dst-timezone"
    case nutritionCollapsed = "nutrition-collapsed"
    case nutritionExpanded = "nutrition-expanded"
    case nutritionSaved = "nutrition-saved"

    var id: String { rawValue }
    var isLimited: Bool {
        switch self {
        case .baselineBuilding, .insufficientMissing, .stale, .contradictory, .anomalous,
             .userDeviceConflict, .offlineCached, .loadingPriorSafe, .error, .aiDisabled,
             .killSwitch, .healthUnavailable, .productionAmbiguous, .dstTimezone: true
        default: false
        }
    }
}

enum CheckInEnergy: String, CaseIterable, Identifiable { case notSet, low, okay, high; var id: String { rawValue } }
enum CheckInSoreness: String, CaseIterable, Identifiable { case notSet, none, some, aLot; var id: String { rawValue } }
enum CheckInStress: String, CaseIterable, Identifiable { case notSet, low, medium, high; var id: String { rawValue } }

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
    case none, empty, loading, error, offline, denied, stale, conflicting
    var id: String { rawValue }
    var titleKey: String { "edge.\(rawValue).title" }
    var bodyKey: String { "edge.\(rawValue).body" }
    var symbol: String {
        switch self {
        case .none: "checkmark.circle"
        case .empty: "target"
        case .loading: "arrow.triangle.2.circlepath"
        case .error: "exclamationmark.circle"
        case .offline: "wifi.slash"
        case .denied: "heart.slash"
        case .stale: "clock.badge.exclamationmark"
        case .conflicting: "arrow.triangle.branch"
        }
    }
}
