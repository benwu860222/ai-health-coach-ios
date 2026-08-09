import SwiftUI

struct AppShellView: View {
    let dependencies: AppDependencies
    @State private var hasCompletedOnboarding = false

    var body: some View {
        if hasCompletedOnboarding {
            AppTabView(dependencies: dependencies)
        } else {
            NavigationStack {
                OnboardingView {
                    hasCompletedOnboarding = true
                }
            }
        }
    }
}

private struct AppTabView: View {
    let dependencies: AppDependencies

    var body: some View {
        TabView {
            NavigationStack { TodayView(dependencies: dependencies) }
                .tabItem { Label("nav.today", systemImage: "sun.max") }

            NavigationStack { HealthView(healthData: dependencies.healthData) }
                .tabItem { Label("nav.health", systemImage: "heart") }

            NavigationStack { MealsView(store: dependencies.meals) }
                .tabItem { Label("nav.meals", systemImage: "fork.knife") }

            NavigationStack { RecommendationsView(client: dependencies.recommendations) }
                .tabItem { Label("nav.recommendations", systemImage: "figure.walk") }

            NavigationStack { SettingsView(store: dependencies.settings) }
                .tabItem { Label("nav.settings", systemImage: "gearshape") }
        }
    }
}

private struct SyntheticBanner: View {
    var body: some View {
        #if SYNTHETIC_FIXTURES
        Label("fixture.banner", systemImage: "testtube.2")
            .font(.caption.weight(.semibold))
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(.yellow.opacity(0.2))
            .accessibilityIdentifier("synthetic-data-banner")
        #endif
    }
}

private struct UnavailableState: View {
    let titleKey: LocalizedStringKey

    var body: some View {
        ContentUnavailableView(
            titleKey,
            systemImage: "hourglass",
            description: Text("unavailable.description")
        )
        .accessibilityIdentifier("feature-unavailable")
    }
}

struct OnboardingView: View {
    var completion: (() -> Void)?
    @Environment(\.dismiss) private var dismiss

    init(completion: (() -> Void)? = nil) {
        self.completion = completion
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                SyntheticBanner()
                Text("onboarding.title").font(.largeTitle.bold())
                Text("onboarding.body")
                Label("onboarding.age", systemImage: "person.crop.circle.badge.checkmark")
                Label("onboarding.noData", systemImage: "lock.shield")
                Text("wellness.disclaimer").font(.footnote).foregroundStyle(.secondary)
                Button {
                    if let completion {
                        completion()
                    } else {
                        dismiss()
                    }
                } label: {
                    Text(LocalizedStringKey(completion == nil ? "onboarding.done" : "onboarding.continue"))
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.large)
            }
            .padding()
        }
        .navigationTitle("nav.onboarding")
    }
}

@MainActor
final class TodayViewModel: ObservableObject {
    enum State { case loading, available(RecoverySnapshot, [DailyRecommendation]), unavailable }
    @Published private(set) var state: State = .loading

    func load(dependencies: AppDependencies) async {
        do {
            async let snapshot = dependencies.healthData.recoverySnapshot()
            async let recommendations = dependencies.recommendations.dailyRecommendations()
            let result = try await (snapshot, recommendations)
            state = .available(result.0, result.1)
        } catch {
            state = .unavailable
        }
    }
}

struct TodayView: View {
    let dependencies: AppDependencies
    @StateObject private var model = TodayViewModel()

    var body: some View {
        Group {
            switch model.state {
            case .loading:
                ProgressView().accessibilityLabel("loading")
            case let .available(snapshot, recommendations):
                ScrollView {
                    VStack(alignment: .leading, spacing: 20) {
                        SyntheticBanner()
                        RecoveryCard(snapshot: snapshot)
                        if let recommendation = recommendations.first {
                            RecommendationCard(recommendation: recommendation)
                        }
                        Text("wellness.disclaimer").font(.footnote).foregroundStyle(.secondary)
                    }
                    .padding()
                }
            case .unavailable:
                UnavailableState(titleKey: "unavailable.today")
            }
        }
        .navigationTitle("nav.today")
        .task { await model.load(dependencies: dependencies) }
    }
}

private struct RecoveryCard: View {
    let snapshot: RecoverySnapshot

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("today.recovery").font(.headline)
            Text(snapshot.score, format: .number).font(.system(.largeTitle, design: .rounded).bold())
            Label(LocalizedStringKey(snapshot.statusKey), systemImage: "gauge.with.dots.needle.50percent")
            Label {
                Text("sufficiency.label") + Text(": ") + Text(LocalizedStringKey(snapshot.sufficiency.localizationKey))
            } icon: {
                Image(systemName: "chart.bar.doc.horizontal")
            }
            Text(LocalizedStringKey(snapshot.freshnessKey)).font(.caption)
            ForEach(snapshot.contributorKeys, id: \.self) { key in
                Label(LocalizedStringKey(key), systemImage: "circle.fill")
            }
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.blue.opacity(0.12), in: RoundedRectangle(cornerRadius: 18))
        .accessibilityElement(children: .combine)
        .accessibilityIdentifier("recovery-card")
    }
}

private struct RecommendationCard: View {
    let recommendation: DailyRecommendation

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(LocalizedStringKey(recommendation.titleKey)).font(.headline)
            Text(LocalizedStringKey(recommendation.reasonKey))
            Label(LocalizedStringKey(recommendation.durationKey), systemImage: "clock")
            Label(LocalizedStringKey(recommendation.intensityKey), systemImage: "waveform.path.ecg")
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.green.opacity(0.12), in: RoundedRectangle(cornerRadius: 18))
    }
}

@MainActor
final class HealthViewModel: ObservableObject {
    @Published private(set) var snapshot: RecoverySnapshot?
    @Published private(set) var unavailable = false

    func load(client: any HealthDataClient) async {
        do { snapshot = try await client.recoverySnapshot() }
        catch { unavailable = true }
    }
}

struct HealthView: View {
    let healthData: any HealthDataClient
    @StateObject private var model = HealthViewModel()

    var body: some View {
        Group {
            if model.snapshot != nil {
                ScrollView {
                    VStack(alignment: .leading, spacing: 16) {
                        SyntheticBanner()
                        Text("health.title").font(.title2.bold())
                        Label("health.synthetic", systemImage: "cylinder.split.1x2")
                        Label("health.onDevice", systemImage: "doc.text")
                        Label("health.noExternal", systemImage: "checkmark.shield")
                        Text("health.boundary").foregroundStyle(.secondary)
                        Text("wellness.disclaimer").font(.footnote).foregroundStyle(.secondary)
                    }.padding()
                }
            } else if model.unavailable {
                UnavailableState(titleKey: "unavailable.health")
            } else { ProgressView() }
        }
        .navigationTitle("nav.health")
        .task { await model.load(client: healthData) }
    }
}

@MainActor
final class MealsViewModel: ObservableObject {
    @Published private(set) var records: [MealRecord] = []
    @Published private(set) var unavailable = false

    func load(store: any MealRecordStore) async {
        do { records = try await store.records() }
        catch { unavailable = true }
    }
}

struct MealsView: View {
    let store: any MealRecordStore
    @StateObject private var model = MealsViewModel()

    var body: some View {
        Group {
            if model.unavailable {
                UnavailableState(titleKey: "unavailable.meals")
            } else if model.records.isEmpty {
                ProgressView()
            } else {
                ScrollView {
                    VStack(alignment: .leading, spacing: 16) {
                        SyntheticBanner()
                        ForEach(model.records) { record in
                            HStack(spacing: 16) {
                                Image(record.fixtureAssetName)
                                    .resizable().scaledToFit().frame(width: 88, height: 88)
                                    .accessibilityLabel("fixture.meal.image.label")
                                VStack(alignment: .leading) {
                                    Text(LocalizedStringKey(record.mealTypeKey)).font(.headline)
                                    Text("fixture.meal.description").foregroundStyle(.secondary)
                                }
                            }
                        }
                        Text("wellness.disclaimer").font(.footnote).foregroundStyle(.secondary)
                    }.padding()
                }
            }
        }
        .navigationTitle("nav.meals")
        .task { await model.load(store: store) }
    }
}

@MainActor
final class RecommendationsViewModel: ObservableObject {
    @Published private(set) var values: [DailyRecommendation] = []
    @Published private(set) var unavailable = false

    func load(client: any RecommendationClient) async {
        do { values = try await client.dailyRecommendations() }
        catch { unavailable = true }
    }
}

struct RecommendationsView: View {
    let client: any RecommendationClient
    @StateObject private var model = RecommendationsViewModel()

    var body: some View {
        Group {
            if model.unavailable { UnavailableState(titleKey: "unavailable.recommendations") }
            else if model.values.isEmpty { ProgressView() }
            else {
                ScrollView {
                    VStack(spacing: 16) {
                        SyntheticBanner()
                        ForEach(model.values) { RecommendationCard(recommendation: $0) }
                        Text("wellness.disclaimer").font(.footnote).foregroundStyle(.secondary)
                    }.padding()
                }
            }
        }
        .navigationTitle("nav.recommendations")
        .task { await model.load(client: client) }
    }
}

struct SettingsView: View {
    let store: any SettingsStore

    var body: some View {
        List {
            Section("settings.data") {
                Label("settings.localOnly", systemImage: "iphone")
                Label("settings.noAccount", systemImage: "person.crop.circle.badge.xmark")
                Label("settings.ephemeral", systemImage: "internaldrive")
                NavigationLink("settings.onboarding") { OnboardingView() }
            }
            Section("settings.about") {
                Text("wellness.disclaimer")
            }
        }
        .navigationTitle("nav.settings")
    }
}
