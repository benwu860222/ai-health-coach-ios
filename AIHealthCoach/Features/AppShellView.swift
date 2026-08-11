import SwiftUI

enum AppDestination: String, CaseIterable, Identifiable, Hashable {
    case today, activity, goals, nutrition, sleep

    var id: String { rawValue }
    var titleKey: String { "nav.\(rawValue)" }
    var symbol: String {
        switch self {
        case .today: "sun.max"
        case .activity: "figure.run"
        case .goals: "target"
        case .nutrition: "fork.knife"
        case .sleep: "moon.zzz"
        }
    }
}

struct AppShellView: View {
    let dependencies: AppDependencies
    @StateObject private var goals: GoalsViewModel
    @State private var selection: AppDestination = .today
    @State private var settingsOrigin: AppDestination?
    @State private var todayPath = NavigationPath()
    @State private var activityPath = NavigationPath()
    @State private var goalsPath = NavigationPath()
    @State private var nutritionPath = NavigationPath()
    @State private var sleepPath = NavigationPath()

    init(dependencies: AppDependencies) {
        self.dependencies = dependencies
        _goals = StateObject(wrappedValue: GoalsViewModel(store: dependencies.goals))
    }

    var body: some View {
        TabView(selection: $selection) {
            NavigationStack(path: $todayPath) {
                TodayView(dependencies: dependencies, goals: goals) { presentSettings(from: .today) }
            }
                .tabItem { Label("nav.today", systemImage: AppDestination.today.symbol) }
                .accessibilityIdentifier("tab-today")
                .tag(AppDestination.today)
            NavigationStack(path: $activityPath) {
                DomainHomeView(domain: .activity, goals: goals) { presentSettings(from: .activity) }
            }
                .tabItem { Label("nav.activity", systemImage: AppDestination.activity.symbol) }
                .accessibilityIdentifier("tab-activity")
                .tag(AppDestination.activity)
            NavigationStack(path: $goalsPath) {
                GoalsHomeView(goals: goals, healthIntegration: dependencies.healthIntegration) { presentSettings(from: .goals) }
            }
                .tabItem { Label("nav.goals", systemImage: AppDestination.goals.symbol) }
                .accessibilityIdentifier("tab-goals")
                .tag(AppDestination.goals)
            NavigationStack(path: $nutritionPath) {
                DomainHomeView(domain: .nutrition, goals: goals) { presentSettings(from: .nutrition) }
            }
                .tabItem { Label("nav.nutrition", systemImage: AppDestination.nutrition.symbol) }
                .accessibilityIdentifier("tab-nutrition")
                .tag(AppDestination.nutrition)
            NavigationStack(path: $sleepPath) {
                DomainHomeView(domain: .sleep, goals: goals) { presentSettings(from: .sleep) }
            }
                .tabItem { Label("nav.sleep", systemImage: AppDestination.sleep.symbol) }
                .accessibilityIdentifier("tab-sleep")
                .tag(AppDestination.sleep)
        }
        .sheet(item: $settingsOrigin) { origin in
            NavigationStack {
                SettingsView(goals: goals, origin: origin)
            }
        }
        .task { await goals.load() }
    }

    private func presentSettings(from origin: AppDestination) {
        selection = origin
        settingsOrigin = origin
    }
}

@MainActor
final class GoalsViewModel: ObservableObject {
    @Published private(set) var values: [LifestyleGoal] = []
    @Published private(set) var isLoaded = false
    private let store: any GoalStore

    init(store: any GoalStore) { self.store = store }

    func load() async {
        values = (try? await store.goals()) ?? []
        isLoaded = true
    }

    func save(_ goal: LifestyleGoal) async {
        try? await store.save(goal)
        await load()
    }

    func checkIn(_ goal: LifestyleGoal) async {
        var updated = goal
        updated.checkInCount += 1
        await save(updated)
    }

    func setPaused(_ paused: Bool, goal: LifestyleGoal, resumeDate: Date? = nil) async {
        var updated = goal
        updated.status = paused ? .paused : .active
        updated.resumeDate = paused ? resumeDate : nil
        await save(updated)
    }

    func remove(_ goal: LifestyleGoal) async {
        try? await store.remove(id: goal.id)
        await load()
    }
}

private struct SyntheticBanner: View {
    var body: some View {
        #if SYNTHETIC_FIXTURES
        Label("fixture.banner", systemImage: "testtube.2")
            .font(.caption.weight(.semibold))
            .padding(12)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(.orange.opacity(0.13), in: RoundedRectangle(cornerRadius: 12))
            .accessibilityIdentifier("synthetic-data-banner")
        #endif
    }
}

private struct WellnessFooter: View {
    var body: some View {
        Label("wellness.disclaimer.short", systemImage: "shield")
            .font(.footnote)
            .foregroundStyle(.secondary)
            .frame(maxWidth: .infinity, alignment: .center)
            .multilineTextAlignment(.center)
            .accessibilityIdentifier("wellness-boundary")
    }
}

private struct WellnessCard<Content: View>: View {
    let content: Content
    init(@ViewBuilder content: () -> Content) { self.content = content() }
    var body: some View {
        VStack(alignment: .leading, spacing: 12) { content }
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(.background, in: RoundedRectangle(cornerRadius: 20))
            .overlay(RoundedRectangle(cornerRadius: 20).stroke(.secondary.opacity(0.16)))
    }
}

private func fixtureEdgeState() -> GoalEdgeState {
    let args = ProcessInfo.processInfo.arguments
    guard let index = args.firstIndex(of: "-AHCEdgeState"), args.indices.contains(index + 1) else { return .none }
    return GoalEdgeState(rawValue: args[index + 1]) ?? .none
}

private struct EdgeStateCard: View {
    let state: GoalEdgeState
    var body: some View {
        if state != .none {
            WellnessCard {
                Label(LocalizedStringKey(state.titleKey), systemImage: state.symbol).font(.headline)
                Text(LocalizedStringKey(state.bodyKey)).foregroundStyle(.secondary)
                if state == .loading {
                    ProgressView().accessibilityLabel(Text("loading"))
                }
                Label("edge.manual.available", systemImage: "hand.tap")
                    .font(.callout.weight(.semibold))
            }
            .accessibilityElement(children: .combine)
            .accessibilityIdentifier("edge-state-\(state.rawValue)")
        }
    }
}

@MainActor
final class TodayViewModel: ObservableObject {
    enum State { case loading, available(RecoverySnapshot, DailyRecommendation?), unavailable }
    @Published private(set) var state: State = .loading
    func load(dependencies: AppDependencies) async {
        do {
            async let snapshot = dependencies.healthData.recoverySnapshot()
            async let recommendations = dependencies.recommendations.dailyRecommendations()
            let result = try await (snapshot, recommendations)
            state = .available(result.0, result.1.first)
        } catch { state = .unavailable }
    }
}

struct TodayView: View {
    let dependencies: AppDependencies
    @ObservedObject var goals: GoalsViewModel
    @StateObject private var model = TodayViewModel()
    let openSettings: () -> Void

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                SyntheticBanner()
                EdgeStateCard(state: fixtureEdgeState())
                if fixtureEdgeState() == .none {
                    switch model.state {
                    case .loading: ProgressView().frame(maxWidth: .infinity).accessibilityLabel("loading")
                    case let .available(snapshot, recommendation):
                        RecoveryCard(snapshot: snapshot)
                        GoalSummaryCard(goals: goals.values)
                        if let recommendation { GuidanceCard(recommendation: recommendation) }
                    case .unavailable:
                        ContentUnavailableView("unavailable.today", systemImage: "hourglass", description: Text("unavailable.description"))
                    }
                }
                WellnessFooter()
            }.padding()
        }
        .background(Color(uiColor: .systemGroupedBackground))
        .navigationTitle("nav.today")
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                SettingsToolbarButton(origin: .today, action: openSettings)
            }
        }
        .task { await model.load(dependencies: dependencies) }
    }
}

private struct RecoveryCard: View {
    let snapshot: RecoverySnapshot
    var body: some View {
        WellnessCard {
            Label("today.recovery", systemImage: "heart.text.square").font(.headline)
            HStack(alignment: .firstTextBaseline) {
                Text(snapshot.score, format: .number).font(.system(.largeTitle, design: .rounded).bold())
                Text(LocalizedStringKey(snapshot.statusKey)).font(.title3.weight(.semibold)).foregroundStyle(.teal)
            }
            Label("today.limitedData", systemImage: "info.circle").foregroundStyle(.secondary)
            Text(LocalizedStringKey(snapshot.freshnessKey)).font(.callout).foregroundStyle(.secondary)
        }
        .accessibilityElement(children: .combine)
        .accessibilityLabel(Text("today.recovery.accessibility") + Text(" \(snapshot.score) ") + Text(LocalizedStringKey(snapshot.statusKey)))
        .accessibilityIdentifier("recovery-card")
    }
}

private struct GoalSummaryCard: View {
    let goals: [LifestyleGoal]
    var body: some View {
        WellnessCard {
            Label("today.goals", systemImage: "target").font(.headline)
            if goals.isEmpty { Text("goals.empty.body").foregroundStyle(.secondary) }
            else {
                ForEach(goals.prefix(2)) { goal in
                    HStack {
                        Image(systemName: goal.domain.symbol)
                        VStack(alignment: .leading) {
                            Text(LocalizedStringKey(goal.intent.titleKey)).font(.headline)
                            Text(LocalizedStringKey("goal.status.\(goal.status.rawValue)"))
                                .font(.caption).foregroundStyle(.secondary)
                        }
                    }
                }
            }
        }.accessibilityIdentifier("today-goals-summary")
    }
}

private struct GuidanceCard: View {
    let recommendation: DailyRecommendation
    var body: some View {
        WellnessCard {
            Label("today.guidance", systemImage: "sparkles").font(.headline)
            Text(LocalizedStringKey(recommendation.titleKey)).font(.title3.weight(.semibold))
            Text(LocalizedStringKey(recommendation.reasonKey)).foregroundStyle(.secondary)
            Label(LocalizedStringKey(recommendation.durationKey), systemImage: "clock")
        }.accessibilityIdentifier("today-guidance-card")
    }
}

struct DomainHomeView: View {
    let domain: GoalDomain
    @ObservedObject var goals: GoalsViewModel
    let openSettings: () -> Void

    private var goal: LifestyleGoal? { goals.values.first { $0.domain == domain } }
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                SyntheticBanner()
                EdgeStateCard(state: fixtureEdgeState())
                WellnessCard {
                    Label(LocalizedStringKey("domain.\(domain.rawValue).snapshot"), systemImage: domain.symbol).font(.title2.bold())
                    Text(LocalizedStringKey("domain.\(domain.rawValue).summary")).foregroundStyle(.secondary)
                }
                WellnessCard {
                    Text("domain.currentGoal").font(.headline)
                    if let goal {
                        Text(LocalizedStringKey(goal.intent.titleKey)).font(.title3.weight(.semibold))
                        Label(LocalizedStringKey("goal.status.\(goal.status.rawValue)"), systemImage: goal.status == .active ? "checkmark.circle" : "pause.circle")
                        Text("goal.qualitative.helper").foregroundStyle(.secondary)
                    } else {
                        Text("domain.noGoal").foregroundStyle(.secondary)
                    }
                }.accessibilityIdentifier("domain-goal-card-\(domain.rawValue)")
                WellnessFooter()
            }.padding()
        }
        .background(Color(uiColor: .systemGroupedBackground))
        .navigationTitle(LocalizedStringKey(domain.titleKey))
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                SettingsToolbarButton(origin: destination, action: openSettings)
            }
        }
    }

    private var destination: AppDestination {
        switch domain {
        case .activity: .activity
        case .nutrition: .nutrition
        case .sleep: .sleep
        }
    }
}

struct GoalsHomeView: View {
    @ObservedObject var goals: GoalsViewModel
    let healthIntegration: any HealthIntegrationAvailability
    let openSettings: () -> Void
    @State private var showingSetup = false
    @State private var selectedGoal: LifestyleGoal?

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                SyntheticBanner()
                EdgeStateCard(state: fixtureEdgeState())
                if goals.values.isEmpty {
                    ContentUnavailableView("goals.empty.title", systemImage: "target", description: Text("goals.empty.body"))
                } else {
                    ForEach(goals.values) { goal in
                        Button { selectedGoal = goal } label: { GoalRow(goal: goal) }
                            .buttonStyle(.plain)
                            .accessibilityIdentifier("goal-row-\(goal.domain.rawValue)")
                    }
                }
                Button { showingSetup = true } label: { Label("goals.add", systemImage: "plus") }
                    .buttonStyle(.borderedProminent).controlSize(.large)
                    .frame(maxWidth: .infinity)
                    .accessibilityIdentifier("add-goal-button")
                WellnessFooter()
            }.padding()
        }
        .background(Color(uiColor: .systemGroupedBackground))
        .navigationTitle("nav.goals")
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                SettingsToolbarButton(origin: .goals, action: openSettings)
            }
        }
        .sheet(isPresented: $showingSetup) {
            NavigationStack { GoalSetupFlowView(goals: goals, healthIntegration: healthIntegration) }
        }
        .sheet(item: $selectedGoal) { goal in
            NavigationStack { GoalDetailView(goalID: goal.id, goals: goals) }
        }
    }
}

private struct GoalRow: View {
    let goal: LifestyleGoal
    var body: some View {
        WellnessCard {
            Label(LocalizedStringKey(goal.domain.titleKey), systemImage: goal.domain.symbol).font(.headline)
            Text(LocalizedStringKey(goal.intent.titleKey)).font(.title3.weight(.semibold))
            HStack {
                Label(LocalizedStringKey("goal.status.\(goal.status.rawValue)"), systemImage: goal.status == .active ? "checkmark.circle" : "pause.circle")
                Spacer()
                Text(LocalizedStringKey("goal.source.\(goal.source.rawValue)")).foregroundStyle(.secondary)
            }.font(.callout)
            if let resumeDate = goal.resumeDate {
                Label {
                    Text(resumeDate, style: .date)
                } icon: { Image(systemName: "calendar") }
                .font(.callout).foregroundStyle(.secondary)
            }
        }
    }
}

struct GoalSetupFlowView: View {
    enum Step: Int { case domains, intent, tracking, source, review }
    @Environment(\.dismiss) private var dismiss
    @ObservedObject var goals: GoalsViewModel
    let healthIntegration: any HealthIntegrationAvailability
    @State private var step: Step = .domains
    @State private var domain: GoalDomain?
    @State private var intent: GoalIntent?
    @State private var tracking: GoalTrackingMode = .qualitative
    @State private var optionalTarget = 3
    @State private var source: GoalDataSource = .manual
    @State private var healthUnavailable = false

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                Text(LocalizedStringKey("goal.setup.step.\(step.rawValue + 1)")).font(.caption.weight(.semibold)).foregroundStyle(.secondary)
                switch step {
                case .domains: domainsStep
                case .intent: intentStep
                case .tracking: trackingStep
                case .source: sourceStep
                case .review: reviewStep
                }
            }.padding()
        }
        .background(Color(uiColor: .systemGroupedBackground))
        .navigationTitle("goal.setup.title")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar { ToolbarItem(placement: .cancellationAction) { Button("action.cancel") { dismiss() } } }
        .alert("health.unavailable.title", isPresented: $healthUnavailable) {
            Button("health.useManual") { source = .manual }
            Button("action.ok", role: .cancel) { }
        } message: { Text("health.unavailable.body") }
    }

    private var domainsStep: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("goal.domains.title").font(.title.bold())
            Text("goal.domains.body").foregroundStyle(.secondary)
            ForEach(GoalDomain.allCases) { value in
                SelectionButton(title: LocalizedStringKey(value.titleKey), systemImage: value.symbol, selected: domain == value) {
                    domain = value; intent = nil
                }.accessibilityIdentifier("domain-option-\(value.rawValue)")
            }
            Button("goal.notSure") { domain = nil; dismiss() }.buttonStyle(.borderless)
            primaryButton("action.continue", enabled: domain != nil) { step = .intent }
        }
    }

    private var intentStep: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("goal.intent.title").font(.title.bold())
            if let domain {
                ForEach(GoalIntent.values(for: domain)) { value in
                    SelectionButton(title: LocalizedStringKey(value.titleKey), systemImage: domain.symbol, selected: intent == value) { intent = value }
                        .accessibilityIdentifier("intent-option-\(value.rawValue)")
                }
            }
            navigationButtons(back: { step = .domains }, nextEnabled: intent != nil, next: { step = .tracking })
        }
    }

    private var trackingStep: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("goal.tracking.title").font(.title.bold())
            SelectionButton(title: "goal.tracking.qualitative", systemImage: "checkmark.circle", selected: tracking == .qualitative) { tracking = .qualitative }
                .accessibilityIdentifier("tracking-qualitative")
            SelectionButton(title: "goal.tracking.optional", systemImage: "number.circle", selected: tracking == .optionalTarget) { tracking = .optionalTarget }
                .accessibilityIdentifier("tracking-optional")
            if tracking == .optionalTarget {
                Stepper(value: $optionalTarget, in: 1...7) { Text("goal.optionalTarget \(optionalTarget)") }
                Text("goal.optional.startingPoint").font(.footnote).foregroundStyle(.secondary)
            }
            navigationButtons(back: { step = .intent }, nextEnabled: true, next: { step = .source })
        }
    }

    private var sourceStep: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("goal.source.title").font(.title.bold())
            Text("goal.source.context").foregroundStyle(.secondary)
            SelectionButton(title: "goal.source.manual", systemImage: "hand.tap", selected: source == .manual) { source = .manual }
                .accessibilityIdentifier("source-manual")
            SelectionButton(title: "goal.source.appleHealth", systemImage: "heart", selected: false) {
                Task {
                    do {
                        if let domain { try await healthIntegration.confirmAvailable(for: domain) }
                        source = .appleHealth
                    } catch { healthUnavailable = true; source = .manual }
                }
            }.accessibilityIdentifier("source-apple-health")
            Text("health.notEnabled.boundary").font(.footnote).foregroundStyle(.secondary)
            Button("goal.source.skip") { dismiss() }
                .frame(maxWidth: .infinity)
                .accessibilityIdentifier("source-skip")
            navigationButtons(back: { step = .tracking }, nextEnabled: true, next: { step = .review })
        }
    }

    private var reviewStep: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("goal.review.title").font(.title.bold())
            if let domain, let intent {
                WellnessCard {
                    Label(LocalizedStringKey(domain.titleKey), systemImage: domain.symbol).font(.headline)
                    Text(LocalizedStringKey(intent.titleKey)).font(.title3.weight(.semibold))
                    Text(LocalizedStringKey(tracking == .qualitative ? "goal.tracking.qualitative" : "goal.tracking.optional"))
                    Text(LocalizedStringKey("goal.source.\(source.rawValue)"))
                    Text("goal.review.privacy").font(.footnote).foregroundStyle(.secondary)
                }
            }
            WellnessFooter()
            navigationButtons(back: { step = .source }, nextTitle: "goal.save", nextEnabled: domain != nil && intent != nil) {
                guard let domain, let intent else { return }
                let goal = LifestyleGoal(id: UUID(), domain: domain, intent: intent, trackingMode: tracking, optionalTarget: tracking == .optionalTarget ? optionalTarget : nil, source: source, status: .active, checkInCount: 0, resumeDate: nil)
                Task { await goals.save(goal); dismiss() }
            }
        }.accessibilityIdentifier("goal-review")
    }

    private func primaryButton(_ title: LocalizedStringKey, enabled: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) { Text(title).frame(maxWidth: .infinity) }.buttonStyle(.borderedProminent).controlSize(.large).disabled(!enabled)
    }

    private func navigationButtons(back: @escaping () -> Void, nextTitle: LocalizedStringKey = "action.continue", nextEnabled: Bool, next: @escaping () -> Void) -> some View {
        VStack(spacing: 10) {
            primaryButton(nextTitle, enabled: nextEnabled, action: next)
            Button("action.back", action: back).frame(maxWidth: .infinity).controlSize(.large)
        }
    }
}

private struct SelectionButton: View {
    let title: LocalizedStringKey
    let systemImage: String
    let selected: Bool
    let action: () -> Void
    var body: some View {
        Button(action: action) {
            HStack(spacing: 14) {
                Image(systemName: systemImage).frame(width: 28)
                Text(title).multilineTextAlignment(.leading)
                Spacer()
                Image(systemName: selected ? "checkmark.circle.fill" : "circle")
            }
            .padding(16).frame(minHeight: 52)
            .background(.background, in: RoundedRectangle(cornerRadius: 16))
            .overlay(RoundedRectangle(cornerRadius: 16).stroke(selected ? Color.accentColor : .secondary.opacity(0.2), lineWidth: selected ? 2 : 1))
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(selected ? .isSelected : [])
    }
}

struct GoalDetailView: View {
    @Environment(\.dismiss) private var dismiss
    let goalID: UUID
    @ObservedObject var goals: GoalsViewModel
    @State private var showingRemove = false
    @State private var showingPause = false
    @State private var showingEdit = false

    private var goal: LifestyleGoal? { goals.values.first { $0.id == goalID } }
    var body: some View {
        ScrollView {
            if let goal {
                VStack(alignment: .leading, spacing: 16) {
                    GoalRow(goal: goal)
                    WellnessCard {
                        Label("goal.checkins", systemImage: "checkmark.seal").font(.headline)
                        Text(goal.checkInCount, format: .number).font(.largeTitle.bold())
                        Button("goal.checkin.action") { Task { await goals.checkIn(goal) } }
                            .buttonStyle(.borderedProminent).accessibilityIdentifier("goal-check-in")
                    }
                    Button("goal.edit") { showingEdit = true }
                        .buttonStyle(.bordered).controlSize(.large).accessibilityIdentifier("goal-edit")
                    Button(goal.status == .paused ? "goal.resume" : "goal.pause") {
                        if goal.status == .paused { Task { await goals.setPaused(false, goal: goal) } }
                        else { showingPause = true }
                    }.buttonStyle(.bordered).controlSize(.large).accessibilityIdentifier("goal-pause-resume")
                    Button("goal.remove", role: .destructive) { showingRemove = true }
                        .controlSize(.large).accessibilityIdentifier("goal-remove")
                    WellnessFooter()
                }.padding()
            }
        }
        .background(Color(uiColor: .systemGroupedBackground))
        .navigationTitle("goal.detail.title")
        .sheet(isPresented: $showingPause) {
            if let goal { NavigationStack { PauseGoalView(goal: goal, goals: goals) } }
        }
        .sheet(isPresented: $showingEdit) {
            if let goal { NavigationStack { EditGoalView(goal: goal, goals: goals) } }
        }
        .alert("goal.remove.title", isPresented: $showingRemove) {
            Button("goal.remove.confirm", role: .destructive) {
                if let goal { Task { await goals.remove(goal); dismiss() } }
            }
            Button("action.cancel", role: .cancel) { }
        } message: { Text("goal.remove.boundary") }
    }
}

private struct EditGoalView: View {
    @Environment(\.dismiss) private var dismiss
    @State var goal: LifestyleGoal
    @ObservedObject var goals: GoalsViewModel
    var body: some View {
        Form {
            Section("goal.intent.title") {
                Picker("goal.intent.title", selection: $goal.intent) {
                    ForEach(GoalIntent.values(for: goal.domain)) { intent in
                        Text(LocalizedStringKey(intent.titleKey)).tag(intent)
                    }
                }
            }
            Section("goal.tracking.title") {
                Picker("goal.tracking.title", selection: $goal.trackingMode) {
                    Text("goal.tracking.qualitative").tag(GoalTrackingMode.qualitative)
                    Text("goal.tracking.optional").tag(GoalTrackingMode.optionalTarget)
                }
                if goal.trackingMode == .optionalTarget {
                    Stepper(value: Binding(get: { goal.optionalTarget ?? 3 }, set: { goal.optionalTarget = $0 }), in: 1...7) {
                        Text("goal.optionalTarget \(goal.optionalTarget ?? 3)")
                    }
                }
            }
        }
        .navigationTitle("goal.edit")
        .toolbar {
            ToolbarItem(placement: .cancellationAction) { Button("action.cancel") { dismiss() } }
            ToolbarItem(placement: .confirmationAction) {
                Button("action.save") { Task { await goals.save(goal); dismiss() } }.accessibilityIdentifier("goal-edit-save")
            }
        }
    }
}

private struct PauseGoalView: View {
    @Environment(\.dismiss) private var dismiss
    let goal: LifestyleGoal
    @ObservedObject var goals: GoalsViewModel
    @State private var hasResumeDate = false
    @State private var resumeDate = Calendar.current.date(byAdding: .day, value: 7, to: Date()) ?? Date()
    var body: some View {
        Form {
            Section { Text("goal.pause.body").foregroundStyle(.secondary) }
            Section {
                Toggle("goal.pause.resumeDate", isOn: $hasResumeDate)
                if hasResumeDate { DatePicker("goal.pause.date", selection: $resumeDate, displayedComponents: .date) }
            }
            Button("goal.pause.confirm") {
                Task { await goals.setPaused(true, goal: goal, resumeDate: hasResumeDate ? resumeDate : nil); dismiss() }
            }.accessibilityIdentifier("goal-pause-confirm")
        }
        .navigationTitle("goal.pause.title")
        .toolbar { ToolbarItem(placement: .cancellationAction) { Button("action.cancel") { dismiss() } } }
    }
}

private struct SettingsToolbarButton: View {
    let origin: AppDestination
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: "gearshape")
        }
        .accessibilityLabel(Text("nav.settings"))
        .accessibilityHint(Text("settings.open.hint"))
        .accessibilityIdentifier("settings-toolbar-button-\(origin.rawValue)")
    }
}

struct SettingsView: View {
    @Environment(\.dismiss) private var dismiss
    @ObservedObject var goals: GoalsViewModel
    let origin: AppDestination
    @State private var showingDelete = false
    var body: some View {
        List {
            Section("settings.health") {
                Label("settings.healthUnavailable", systemImage: "heart.slash")
                Text("health.notEnabled.boundary").font(.footnote).foregroundStyle(.secondary)
            }
            Section("settings.goalData") {
                Label("settings.localOnly", systemImage: "iphone")
                Text("settings.goalDeletionBoundary").font(.footnote).foregroundStyle(.secondary)
                Button("settings.deleteGoals", role: .destructive) { showingDelete = true }
            }
            Section("settings.privacy") {
                Label("settings.noAccount", systemImage: "person.crop.circle.badge.xmark")
                Label("settings.noNetwork", systemImage: "network.slash")
            }
            Section("settings.about") { Text("wellness.disclaimer") }
            Text("settings.systemBehavior")
                .font(.footnote)
                .foregroundStyle(.secondary)
                .frame(maxWidth: .infinity, alignment: .center)
                .listRowBackground(Color.clear)
        }
        .navigationTitle("nav.settings")
        .navigationBarTitleDisplayMode(.large)
        .toolbar {
            ToolbarItem(placement: .confirmationAction) {
                Button("action.done") { dismiss() }
                    .accessibilityHint(Text("settings.done.hint.\(origin.rawValue)"))
                    .accessibilityIdentifier("settings-done-button")
            }
        }
        .accessibilityIdentifier("settings-screen")
        .alert("settings.deleteGoals.title", isPresented: $showingDelete) {
            Button("settings.deleteGoals.confirm", role: .destructive) {
                Task { for goal in goals.values { await goals.remove(goal) } }
            }
            Button("action.cancel", role: .cancel) { }
        } message: { Text("settings.goalDeletionBoundary") }
    }
}
