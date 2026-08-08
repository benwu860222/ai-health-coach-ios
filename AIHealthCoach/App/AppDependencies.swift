import Foundation

struct AppDependencies: Sendable {
    let healthData: any HealthDataClient
    let recommendations: any RecommendationClient
    let meals: any MealRecordStore
    let settings: any SettingsStore

    static func live() -> Self {
        #if PRODUCTION
        return Self(
            healthData: UnavailableHealthDataClient(),
            recommendations: UnavailableRecommendationClient(),
            meals: UnavailableMealRecordStore(),
            settings: UnavailableSettingsStore()
        )
        #else
        return Self(
            healthData: SyntheticHealthDataClient(),
            recommendations: SyntheticRecommendationClient(),
            meals: SyntheticMealRecordStore(),
            settings: InMemorySettingsStore()
        )
        #endif
    }
}
