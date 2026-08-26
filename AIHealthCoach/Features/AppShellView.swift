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
                TodayView(dependencies: dependencies, goals: goals, openDomain: { selection = $0 }) { presentSettings(from: .today) }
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

struct TodayView: View {
    let dependencies: AppDependencies
    @ObservedObject var goals: GoalsViewModel
    let openDomain: (AppDestination) -> Void
    let openSettings: () -> Void
    @State private var sheet: TodaySheet?
    @State private var completed = false
    @State private var checkInSaved = false
    @State private var energy: CheckInEnergy = .notSet
    @State private var soreness: CheckInSoreness = .notSet
    @State private var stress: CheckInStress = .notSet
    @State private var selectedContext: ContextChoice?
    @State private var selectedNutrition: Set<String> = []
    @State private var observationRouteFailure = false

    private var fixture: TodayFixture {
        #if SYNTHETIC_FIXTURES
        let arguments = ProcessInfo.processInfo.arguments
        if let index = arguments.firstIndex(of: "-AHCTodayFixture"), arguments.indices.contains(index + 1) {
            return TodayFixture(rawValue: arguments[index + 1]) ?? .morningDefault
        }
        return .morningDefault
        #else
        return .productionAmbiguous
        #endif
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                SyntheticBanner()
                EdgeStateCard(state: fixtureEdgeState())
                daypartHeader
                if fixture.isLimited {
                    LimitedTodayRoot(
                        fixture: fixture,
                        completed: completed,
                        openCheckIn: { sheet = .checkIn },
                        markDone: { completed.toggle() },
                        openContext: { sheet = .adjust },
                        openWhy: { sheet = .why }
                    )
                }
                else { availableRoot }
                WellnessFooter()
            }.padding()
        }
        .background(TodayPalette.background.ignoresSafeArea())
        .navigationTitle("nav.today")
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                SettingsToolbarButton(origin: .today, action: openSettings)
            }
        }
        .sheet(item: $sheet) { destination in
            NavigationStack {
                switch destination {
                case .checkIn:
                    CheckInSheet(energy: $energy, soreness: $soreness, stress: $stress, saved: $checkInSaved)
                case .why: WhyPlanSheet(partial: fixture == .whyPartial || fixture.isLimited)
                case .adjust:
                    ContextSheet(committed: selectedContext) { choice in
                        selectedContext = choice == .noAdditional ? nil : choice
                        if choice.isConservative { completed = false }
                        sheet = choice.isConservative ? .override : nil
                    }
                case .override: ConservativeOverrideSheet()
                case .access: AccessReviewSheet(openCheckIn: { sheet = .checkIn })
                case .nutrition: NutritionSheet(selected: $selectedNutrition)
                }
            }
        }
        .alert("today.observation.routeUnavailable.title", isPresented: $observationRouteFailure) {
            Button("action.done", role: .cancel) {}
        } message: {
            Text("today.observation.routeUnavailable.detail")
        }
        .onAppear { configureFixture() }
    }

    private var daypartHeader: some View {
        VStack(alignment: .leading, spacing: 3) {
            Text(daypartKey).font(.system(.largeTitle, design: .rounded).bold())
            Label(fixture == .dstTimezone ? "today.updated.timezone" : "today.updated.synthetic", systemImage: "clock")
                .font(.caption.weight(.semibold)).foregroundStyle(.secondary)
                .accessibilityIdentifier("today-freshness")
        }
    }

    private var daypartKey: LocalizedStringKey {
        switch fixture {
        case .daytimeProgress: "today.greeting.daytime"
        case .eveningCompleted, .eveningNotCompleted: "today.greeting.evening"
        default: "today.greeting.morning"
        }
    }

    @ViewBuilder private var availableRoot: some View {
        StatusCard(fixture: fixture)
        Button { sheet = .checkIn } label: {
            TodayCard {
                Label("today.checkin.title", systemImage: "slider.horizontal.3").font(.headline)
                Text(checkInSaved ? "today.checkin.saved" : "today.checkin.prompt").foregroundStyle(.secondary)
            }
        }.buttonStyle(.plain).accessibilityIdentifier("today-checkin")
        PlanCard(completed: completed || fixture == .eveningCompleted, evening: fixture == .eveningNotCompleted, markDone: { completed.toggle() }, adjust: { sheet = .adjust }, why: { sheet = .why })
        observations
        goalsCard
        Button { sheet = .nutrition } label: {
            TodayCard {
                Label("today.nutrition.title", systemImage: "fork.knife").font(.headline)
                Text(selectedNutrition.isEmpty ? "today.nutrition.collapsed" : "today.nutrition.saved").foregroundStyle(.secondary)
            }
        }.buttonStyle(.plain).accessibilityIdentifier("today-nutrition")
    }

    private var observations: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("today.observations").font(.title3.weight(.semibold)).accessibilityAddTraits(.isHeader)
            Text("today.observations.subtitle").font(.caption.weight(.semibold)).foregroundStyle(.secondary)
            ForEach(TodayObservation.allCases) { observation in
                let state = observationFixture.state(for: observation)
                Button { open(observation) } label: {
                    TodayCard {
                        HStack(alignment: .firstTextBaseline, spacing: 12) {
                            Image(systemName: observation.symbol)
                                .font(.title3)
                                .foregroundStyle(observation == .overnight ? TodayPalette.caution : TodayPalette.teal)
                                .frame(width: 28)
                                .accessibilityHidden(true)
                            Text(LocalizedStringKey(observation.titleKey)).font(.headline)
                            Spacer(minLength: 8)
                            HStack(spacing: 5) {
                                Image(systemName: observation.destination.symbol)
                                Text(LocalizedStringKey(observation.destination.titleKey)).font(.caption.weight(.semibold))
                            }
                            .foregroundStyle(.secondary)
                            .accessibilityHidden(true)
                            Image(systemName: "chevron.right").font(.caption.weight(.semibold)).foregroundStyle(.tertiary).accessibilityHidden(true)
                        }
                        Text(LocalizedStringKey(state.detailKey(for: observation)))
                            .font(.subheadline.weight(state.isConservative ? .semibold : .regular))
                            .foregroundStyle(state.isConservative ? TodayPalette.caution : .secondary)
                        if observation != .overnight {
                            PersonalBaselineStrip(state: state)
                        }
                    }
                }
                .buttonStyle(.plain)
                .accessibilityElement(children: .ignore)
                .accessibilityLabel(Text(LocalizedStringKey(state.accessibilityKey(for: observation))))
                .accessibilityHint(Text(LocalizedStringKey(observation.destinationHintKey)))
                .accessibilityIdentifier("observation-\(observation.rawValue)")
            }
            Text("today.observations.baseline.note").font(.caption).foregroundStyle(.secondary)
        }
    }

    private var observationFixture: TodayObservationFixture {
        #if SYNTHETIC_FIXTURES
        let arguments = ProcessInfo.processInfo.arguments
        if let index = arguments.firstIndex(of: "-AHCObservationFixture"), arguments.indices.contains(index + 1) {
            return TodayObservationFixture(rawValue: arguments[index + 1]) ?? .usual
        }
        return .usual
        #else
        return .unavailable
        #endif
    }

    private var goalsCard: some View {
        TodayCard {
            Label("today.goals.title", systemImage: "target").font(.headline)
            if displayedGoals.isEmpty {
                Text("today.goals.none").foregroundStyle(.secondary)
                goalRootButton("today.goals.choose", identifier: "today-choose-goal")
            } else {
                ForEach(Array(displayedGoals.prefix(3).enumerated()), id: \.element.id) { index, goal in
                    Button { openDomain(.goals) } label: {
                        HStack(spacing: 12) {
                            Image(systemName: goal.domain.symbol).foregroundStyle(TodayPalette.teal).frame(width: 24).accessibilityHidden(true)
                            VStack(alignment: .leading, spacing: 2) {
                                Text(LocalizedStringKey(goal.intent.titleKey)).font(.body.weight(.semibold))
                                Text(LocalizedStringKey(goal.domain.titleKey)).font(.caption).foregroundStyle(.secondary)
                            }
                            Spacer()
                            Image(systemName: "chevron.right").font(.caption.weight(.semibold)).foregroundStyle(.tertiary).accessibilityHidden(true)
                        }.frame(maxWidth: .infinity, minHeight: 44, alignment: .leading).contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel(goalAccessibilityLabel(goal))
                    .accessibilityHint(Text("today.goals.opens.hint"))
                    .accessibilityIdentifier("today-goal-\(index)")
                }
                if displayedGoals.count > 3 {
                    goalRootButton("today.goals.more", identifier: "today-more-goals")
                        .accessibilityLabel(Text(String(format: TodayLocalization.value("today.goals.more.accessibility") ?? "%d", displayedGoals.count - 3)))
                }
            }
        }
    }

    private var displayedGoals: [LifestyleGoal] {
        if fixture == .noGoals { return [] }
        if fixture == .moreThanThreeGoals { return TodayGoalFixtures.five }
        let arguments = ProcessInfo.processInfo.arguments
        if let index = arguments.firstIndex(of: "-AHCTodayGoalCount"), arguments.indices.contains(index + 1),
           let count = Int(arguments[index + 1]) {
            return Array(TodayGoalFixtures.five.prefix(max(0, min(count, 5))))
        }
        return goals.values
    }

    private func goalAccessibilityLabel(_ goal: LifestyleGoal) -> String {
        let name = TodayLocalization.value(goal.intent.titleKey) ?? ""
        let category = TodayLocalization.value(goal.domain.titleKey) ?? ""
        let opens = TodayLocalization.value("today.goals.opens.accessibility") ?? ""
        return "\(name), \(category), \(opens)"
    }

    private func goalRootButton(_ title: LocalizedStringKey, identifier: String) -> some View {
        Button { openDomain(.goals) } label: {
            HStack {
                Text(title).font(.body.weight(.semibold))
                Spacer()
                Image(systemName: "chevron.right").font(.caption.weight(.semibold)).accessibilityHidden(true)
            }.frame(maxWidth: .infinity, minHeight: 44, alignment: .leading).contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityHint(Text("today.goals.opens.hint"))
        .accessibilityIdentifier(identifier)
    }

    private func open(_ observation: TodayObservation) {
        if ProcessInfo.processInfo.arguments.contains("-AHCObservationRoutesUnavailable") {
            observationRouteFailure = true
        } else {
            openDomain(observation.destination)
        }
    }

    private func configureFixture() {
        if fixture == .eveningCompleted { completed = true }
        switch fixture {
        case .whySufficient, .whyPartial: sheet = .why
        case .checkinUnset, .checkinSelected, .checkinSaved, .checkinEdited:
            if fixture != .checkinUnset { energy = .okay; soreness = .some; stress = .medium }
            checkInSaved = fixture == .checkinSaved
            sheet = .checkIn
        case .contextAdjustment: sheet = .adjust
        case .conservativeOverride: sheet = .override
        case .accessReview: sheet = .access
        case .nutritionExpanded, .nutritionSaved:
            if fixture == .nutritionSaved { selectedNutrition = ["regular", "produce", "protein", "hydration"] }
            sheet = .nutrition
        case .nutritionCollapsed: break
        default: break
        }
    }
}

private enum TodaySheet: String, Identifiable { case checkIn, why, adjust, override, access, nutrition; var id: String { rawValue } }

enum TodayLocalization {
    static func value(_ key: String, bundle: Bundle = .main) -> String? {
        let localized = bundle.localizedString(forKey: key, value: nil, table: nil)
        guard localized != key, !containsInternalIdentifier(localized) else { return nil }
        return localized
    }

    static func containsInternalIdentifier(_ value: String) -> Bool {
        value.range(
            of: #"\b(?:today|nav|fixture)\.[A-Za-z0-9_-]+"#,
            options: [.regularExpression, .caseInsensitive]
        ) != nil
    }
}

enum TodayObservation: String, CaseIterable, Identifiable {
    case sleep, activity, overnight
    var id: String { rawValue }
    var titleKey: String { "today.observation.\(rawValue)" }
    var destinationHintKey: String { "today.observation.\(rawValue).hint" }
    var symbol: String { self == .sleep ? "bed.double" : self == .activity ? "figure.walk.motion" : "circle.lefthalf.filled" }
    var destination: AppDestination { self == .sleep ? .sleep : .activity }
}

enum TodayBaselineCategory: String, CaseIterable, Identifiable {
    case below, usual, above
    var id: String { rawValue }
    var titleKey: String { "today.observation.baseline.\(rawValue)" }
}

enum TodayObservationState: Equatable {
    case category(TodayBaselineCategory)
    case missing
    case staleExcluded
    case unavailable
    case mixed

    var selectedCategory: TodayBaselineCategory? {
        guard case let .category(category) = self else { return nil }
        return category
    }

    var isConservative: Bool {
        switch self {
        case .missing, .staleExcluded, .unavailable, .mixed: true
        case .category: false
        }
    }

    func detailKey(for observation: TodayObservation) -> String {
        switch self {
        case .category(.below): "today.observation.\(observation.rawValue).below.detail"
        case .category(.usual): "today.observation.\(observation.rawValue).usual.detail"
        case .category(.above): "today.observation.\(observation.rawValue).above.detail"
        case .missing: "today.observation.state.missing.detail"
        case .staleExcluded: "today.observation.state.staleExcluded.detail"
        case .unavailable: "today.observation.state.unavailable.detail"
        case .mixed: "today.observation.state.mixed.detail"
        }
    }

    func accessibilityKey(for observation: TodayObservation) -> String {
        "today.observation.\(observation.rawValue).\(accessibilitySuffix).accessibility"
    }

    private var accessibilitySuffix: String {
        switch self {
        case .category(.below): "below"
        case .category(.usual): "usual"
        case .category(.above): "above"
        case .missing: "missing"
        case .staleExcluded: "staleExcluded"
        case .unavailable: "unavailable"
        case .mixed: "mixed"
        }
    }
}

enum TodayObservationFixture: String, CaseIterable {
    case usual
    case sleepBelow = "sleep-below"
    case activityAbove = "activity-above"
    case missing
    case staleExcluded = "stale-excluded"
    case unavailable

    func state(for observation: TodayObservation) -> TodayObservationState {
        if observation == .overnight { return .mixed }
        switch (self, observation) {
        case (.sleepBelow, .sleep): return TodayObservationState.category(.below)
        case (.activityAbove, .activity): return TodayObservationState.category(.above)
        case (.missing, .sleep): return TodayObservationState.missing
        case (.staleExcluded, .activity): return TodayObservationState.staleExcluded
        case (.unavailable, .sleep): return TodayObservationState.unavailable
        default: return TodayObservationState.category(.usual)
        }
    }
}

private struct PersonalBaselineStrip: View {
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    @Environment(\.colorSchemeContrast) private var contrast
    let state: TodayObservationState

    var body: some View {
        Group {
            if let selected = state.selectedCategory {
                if dynamicTypeSize.isAccessibilitySize {
                    VStack(spacing: 6) { slots(selected: selected) }
                } else {
                    HStack(spacing: 8) { slots(selected: selected) }
                }
            } else {
                Label(LocalizedStringKey(emptyStateKey), systemImage: "exclamationmark.triangle")
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(TodayPalette.caution)
                    .frame(maxWidth: .infinity, minHeight: 44, alignment: .leading)
                    .padding(.horizontal, 12)
                    .background(TodayPalette.surface, in: RoundedRectangle(cornerRadius: 14))
                    .overlay(RoundedRectangle(cornerRadius: 14).stroke(TodayPalette.caution, lineWidth: contrast == .increased ? 2 : 1))
            }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityHidden(true)
    }

    private var emptyStateKey: String {
        switch state {
        case .missing: "today.observation.state.missing.empty"
        case .staleExcluded: "today.observation.state.staleExcluded.empty"
        case .unavailable: "today.observation.state.unavailable.empty"
        default: "today.observation.state.noMarker.empty"
        }
    }

    @ViewBuilder private func slots(selected: TodayBaselineCategory) -> some View {
        ForEach(TodayBaselineCategory.allCases) { category in
            let isSelected = category == selected
            HStack(spacing: 6) {
                Image(systemName: isSelected ? "diamond.fill" : "diamond")
                    .font(.caption2.weight(.bold))
                Text(LocalizedStringKey(category.titleKey))
                    .font(.caption.weight(isSelected ? .bold : .semibold))
                    .multilineTextAlignment(.center)
            }
            .foregroundStyle(isSelected ? TodayPalette.teal : .secondary)
            .frame(maxWidth: .infinity, minHeight: 38)
            .padding(.horizontal, 6)
            .background(isSelected ? TodayPalette.elevated : TodayPalette.surface, in: RoundedRectangle(cornerRadius: 14))
            .overlay(
                RoundedRectangle(cornerRadius: 14)
                    .stroke(isSelected ? TodayPalette.teal : TodayPalette.border, lineWidth: contrast == .increased || isSelected ? 2 : 1)
            )
        }
    }
}

private enum TodayGoalFixtures {
    private static func goal(_ id: String, _ intent: GoalIntent) -> LifestyleGoal {
        LifestyleGoal(
            id: UUID(uuidString: id)!, domain: intent.domain, intent: intent,
            trackingMode: .qualitative, optionalTarget: nil, source: .manual,
            status: .active, checkInCount: 0, resumeDate: nil
        )
    }

    static let five: [LifestyleGoal] = [
        goal("12000000-0000-0000-0000-000000000001", .moveMore),
        goal("12000000-0000-0000-0000-000000000002", .balancedMeals),
        goal("12000000-0000-0000-0000-000000000003", .consistentSchedule),
        goal("12000000-0000-0000-0000-000000000004", .recoverBetter),
        goal("12000000-0000-0000-0000-000000000005", .windDown)
    ]
}

private enum TodayPalette {
    static let background = Color(uiColor: UIColor { $0.userInterfaceStyle == .dark ? UIColor(red: 7/255, green: 22/255, blue: 28/255, alpha: 1) : UIColor(red: 247/255, green: 250/255, blue: 248/255, alpha: 1) })
    static let surface = Color(uiColor: UIColor { $0.userInterfaceStyle == .dark ? UIColor(red: 18/255, green: 37/255, blue: 43/255, alpha: 1) : .white })
    static let teal = Color(uiColor: UIColor { $0.userInterfaceStyle == .dark ? UIColor(red: 69/255, green: 214/255, blue: 192/255, alpha: 1) : UIColor(red: 11/255, green: 120/255, blue: 107/255, alpha: 1) })
    static let primaryActionForeground = Color(uiColor: UIColor { $0.userInterfaceStyle == .dark ? UIColor(red: 7/255, green: 22/255, blue: 28/255, alpha: 1) : .white })
    static let blue = Color(uiColor: UIColor { $0.userInterfaceStyle == .dark ? UIColor(red: 116/255, green: 195/255, blue: 223/255, alpha: 1) : UIColor(red: 34/255, green: 113/255, blue: 139/255, alpha: 1) })
    static let elevated = Color(uiColor: UIColor { $0.userInterfaceStyle == .dark ? UIColor(red: 21/255, green: 53/255, blue: 49/255, alpha: 1) : UIColor(red: 237/255, green: 248/255, blue: 245/255, alpha: 1) })
    static let adaptSurface = Color(uiColor: UIColor { $0.userInterfaceStyle == .dark ? UIColor(red: 24/255, green: 63/255, blue: 80/255, alpha: 1) : UIColor(red: 221/255, green: 239/255, blue: 244/255, alpha: 1) })
    static let border = Color(uiColor: UIColor { $0.userInterfaceStyle == .dark ? UIColor(red: 53/255, green: 80/255, blue: 88/255, alpha: 1) : UIColor(red: 212/255, green: 225/255, blue: 222/255, alpha: 1) })
    static let caution = Color(uiColor: UIColor { $0.userInterfaceStyle == .dark ? UIColor(red: 1, green: 208/255, blue: 106/255, alpha: 1) : UIColor(red: 144/255, green: 96/255, blue: 0, alpha: 1) })
}

private struct TodayCard<Content: View>: View {
    @Environment(\.colorSchemeContrast) private var contrast
    let content: Content
    init(@ViewBuilder content: () -> Content) { self.content = content() }
    var body: some View {
        VStack(alignment: .leading, spacing: 10) { content }
            .padding(18).frame(maxWidth: .infinity, alignment: .leading)
            .background(TodayPalette.surface, in: RoundedRectangle(cornerRadius: 28))
            .overlay(RoundedRectangle(cornerRadius: 28).stroke(.secondary.opacity(contrast == .increased ? 0.55 : 0.18), lineWidth: contrast == .increased ? 2 : 1))
    }
}

private struct StatusCard: View {
    let fixture: TodayFixture
    var body: some View {
        TodayCard {
            Label("today.status.label", systemImage: "waveform.path.ecg").font(.caption.weight(.semibold)).foregroundStyle(TodayPalette.teal)
            Text(fixture == .eveningCompleted || fixture == .eveningNotCompleted ? "today.status.evening" : "today.status.steady")
                .font(.system(.title, design: .rounded).bold()).accessibilityAddTraits(.isHeader)
            Text("today.status.detail").foregroundStyle(.secondary)
        }
        .accessibilityElement(children: .combine)
        .accessibilityLabel(Text("today.status.accessibility"))
        .accessibilityIdentifier("today-status")
    }
}

private struct PlanCard: View {
    let completed: Bool
    let evening: Bool
    let markDone: () -> Void
    let adjust: () -> Void
    let why: () -> Void
    var body: some View {
        TodayCard {
            Label(completed ? "today.plan.completed.label" : "today.plan.label", systemImage: completed ? "checkmark.circle.fill" : "figure.walk.motion")
                .font(.caption.weight(.semibold)).foregroundStyle(TodayPalette.blue)
            Text(completed ? "today.plan.completed.title" : evening ? "today.plan.evening.title" : "today.plan.title")
                .font(.system(.title3, design: .rounded).weight(.semibold)).accessibilityAddTraits(.isHeader)
            Text(completed ? "today.plan.completed.detail" : "today.plan.bounds").foregroundStyle(.secondary)
            Text("today.plan.reason").font(.subheadline).foregroundStyle(.secondary)
            PlanActionGroup(completed: completed, markDone: markDone, updateContext: adjust, why: why)
        }.accessibilityIdentifier("today-one-plan")
    }
}

private struct PlanActionGroup: View {
    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    let completed: Bool
    let markDone: () -> Void
    let updateContext: () -> Void
    let why: () -> Void

    var body: some View {
        PlanActionLayout(forceVertical: dynamicTypeSize.isAccessibilitySize || !localizedTitlesFitApprovedControl) {
            completionButton
            if TodayLocalization.value("today.plan.context") != nil {
                actionButton("today.plan.context", symbol: "arrow.triangle.2.circlepath", action: updateContext)
                    .buttonStyle(PlanActionButtonStyle(role: .adapt))
                    .frame(maxWidth: .infinity)
                    .accessibilityLabel(Text("today.plan.context.accessibility"))
                    .accessibilityHint(Text("today.plan.context.hint"))
                    .accessibilityIdentifier("today-plan-context")
            }
            actionButton("today.plan.why", symbol: "info.circle", action: why)
                .buttonStyle(PlanActionButtonStyle(role: .neutral))
                .frame(maxWidth: .infinity)
                .accessibilityLabel(Text("today.plan.why.accessibility"))
                .accessibilityHint(Text("today.plan.why.hint"))
                .accessibilityIdentifier("today-plan-why")
        }
        .accessibilityElement(children: .contain)
    }

    private var localizedTitlesFitApprovedControl: Bool {
        let keys = [completed ? "today.plan.undo" : "today.plan.done", "today.plan.context", "today.plan.why"]
        // Accessibility categories are handled above; measure the approved standard callout token here.
        let font = UIFont.systemFont(ofSize: 16, weight: .semibold)
        return keys.allSatisfy { key in
            guard let value = TodayLocalization.value(key) else { return false }
            let textWidth = (value as NSString).size(withAttributes: [.font: font]).width
            return textWidth + 20 <= 120
        }
    }

    @ViewBuilder private var completionButton: some View {
        if completed {
            actionButton("today.plan.undo", symbol: "arrow.uturn.backward", action: markDone)
                .buttonStyle(PlanActionButtonStyle(role: .neutral))
                .frame(maxWidth: .infinity)
                .accessibilityLabel(Text("today.plan.undo.accessibility"))
                .accessibilityHint(Text("today.plan.undo.hint"))
                .accessibilityIdentifier("today-plan-completion")
        } else {
            actionButton("today.plan.done", symbol: "checkmark.circle.fill", action: markDone)
                .buttonStyle(PlanActionButtonStyle(role: .primary))
                .frame(maxWidth: .infinity)
                .accessibilityLabel(Text("today.plan.done.accessibility"))
                .accessibilityHint(Text("today.plan.done.hint"))
                .accessibilityIdentifier("today-plan-completion")
        }
    }

    private func actionButton(_ title: LocalizedStringKey, symbol: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Label(title, systemImage: symbol)
                .font(.callout.weight(.semibold))
                .lineLimit(1)
                .frame(maxWidth: .infinity, minHeight: 44)
                .contentShape(Rectangle())
        }
    }
}

private struct PlanActionButtonStyle: ButtonStyle {
    enum Role { case primary, adapt, neutral }
    let role: Role

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding(.horizontal, 4)
            .frame(maxWidth: .infinity, minHeight: 44)
            .foregroundStyle(foreground)
            .background(background.opacity(configuration.isPressed ? 0.72 : 1), in: RoundedRectangle(cornerRadius: 14))
            .overlay(RoundedRectangle(cornerRadius: 14).stroke(border, lineWidth: role == .primary ? 0 : 1))
    }

    private var foreground: Color {
        switch role {
        case .primary: TodayPalette.primaryActionForeground
        case .adapt: TodayPalette.blue
        case .neutral: .primary
        }
    }

    private var background: Color {
        switch role {
        case .primary: TodayPalette.teal
        case .adapt: TodayPalette.adaptSurface
        case .neutral: TodayPalette.surface
        }
    }

    private var border: Color {
        switch role {
        case .primary: .clear
        case .adapt: TodayPalette.blue
        case .neutral: TodayPalette.border
        }
    }
}

private struct PlanActionLayout: Layout {
    let forceVertical: Bool
    private let horizontalSpacing: CGFloat = 8
    private let verticalSpacing: CGFloat = 6
    private let minimumHorizontalWidth: CGFloat = 300

    private func metrics(_ proposal: ProposedViewSize, subviews: Subviews) -> (vertical: Bool, sizes: [CGSize], width: CGFloat) {
        let sizes = subviews.map { $0.sizeThatFits(.unspecified) }
        let available = proposal.width ?? minimumHorizontalWidth
        let needsVertical = forceVertical || available < minimumHorizontalWidth
        return (needsVertical, sizes, available)
    }

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let result = metrics(proposal, subviews: subviews)
        if result.vertical {
            let height = result.sizes.reduce(CGFloat.zero) { $0 + max(44, $1.height) } + verticalSpacing * CGFloat(max(0, subviews.count - 1))
            return CGSize(width: result.width, height: height)
        }
        return CGSize(width: result.width, height: max(44, result.sizes.map(\.height).max() ?? 44))
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let result = metrics(ProposedViewSize(width: bounds.width, height: bounds.height), subviews: subviews)
        if result.vertical {
            var y = bounds.minY
            for (index, subview) in subviews.enumerated() {
                let height = max(44, result.sizes[index].height)
                subview.place(at: CGPoint(x: bounds.minX, y: y), proposal: ProposedViewSize(width: bounds.width, height: height))
                y += height + verticalSpacing
            }
        } else {
            let width = (bounds.width - horizontalSpacing * CGFloat(max(0, subviews.count - 1))) / CGFloat(max(1, subviews.count))
            for (index, subview) in subviews.enumerated() {
                subview.place(
                    at: CGPoint(x: bounds.minX + CGFloat(index) * (width + horizontalSpacing), y: bounds.minY),
                    proposal: ProposedViewSize(width: width, height: bounds.height)
                )
            }
        }
    }
}

private struct LimitedTodayRoot: View {
    let fixture: TodayFixture
    let completed: Bool
    let openCheckIn: () -> Void
    let markDone: () -> Void
    let openContext: () -> Void
    let openWhy: () -> Void
    var body: some View {
        TodayCard {
            Label(limitedCopy("label"), systemImage: symbol).font(.caption.weight(.semibold)).foregroundStyle(TodayPalette.caution)
            Text(limitedCopy("title")).font(.system(.title3, design: .rounded).bold()).accessibilityAddTraits(.isHeader)
            Text(limitedCopy("detail")).foregroundStyle(.secondary)
        }
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(limitedCopy("label")). \(limitedCopy("title")). \(limitedCopy("detail"))")
        .accessibilityIdentifier("today-limited-\(fixture.rawValue)")
        TodayCard {
            Label("today.plan.conservative", systemImage: "shield.lefthalf.filled").font(.caption.weight(.semibold)).foregroundStyle(TodayPalette.teal)
            Text(limitedCopy("plan")).font(.system(.title3, design: .rounded).bold())
            Text("today.plan.talktest").foregroundStyle(.secondary)
            PlanActionGroup(completed: completed, markDone: markDone, updateContext: openContext, why: openWhy)
        }
        TodayCard {
            Text("today.availableInformation").font(.headline)
            Text(fixture == .offlineCached ? "today.available.cached" : "today.available.limited")
            Button("today.checkin.available", action: openCheckIn).frame(minHeight: 44)
        }
    }
    private var symbol: String {
        switch fixture {
        case .stale: "clock.badge.exclamationmark"
        case .contradictory: "arrow.triangle.branch"
        case .offlineCached: "wifi.slash"
        case .healthUnavailable: "heart.slash"
        case .productionAmbiguous: "lock.shield"
        case .dstTimezone: "globe.americas"
        default: "shield.lefthalf.filled"
        }
    }
    private func limitedCopy(_ suffix: String) -> String {
        TodayLocalization.value("today.limited.\(fixture.rawValue).\(suffix)")
            ?? TodayLocalization.value("today.limited.generic.\(suffix)")
            ?? ""
    }
}

private struct CheckInSheet: View {
    @Environment(\.dismiss) private var dismiss
    @Binding var energy: CheckInEnergy
    @Binding var soreness: CheckInSoreness
    @Binding var stress: CheckInStress
    @Binding var saved: Bool
    @State private var stagedEnergy: CheckInEnergy
    @State private var stagedSoreness: CheckInSoreness
    @State private var stagedStress: CheckInStress

    init(energy: Binding<CheckInEnergy>, soreness: Binding<CheckInSoreness>, stress: Binding<CheckInStress>, saved: Binding<Bool>) {
        _energy = energy
        _soreness = soreness
        _stress = stress
        _saved = saved
        _stagedEnergy = State(initialValue: energy.wrappedValue)
        _stagedSoreness = State(initialValue: soreness.wrappedValue)
        _stagedStress = State(initialValue: stress.wrappedValue)
    }

    var body: some View {
        Form {
            Section { Text("today.checkin.optional").foregroundStyle(.secondary) }
            Section {
                menuRow("today.checkin.energy", identifier: "energy", selection: $stagedEnergy, values: CheckInEnergy.allCases)
                menuRow("today.checkin.soreness", identifier: "soreness", selection: $stagedSoreness, values: CheckInSoreness.allCases)
                menuRow("today.checkin.stress", identifier: "stress", selection: $stagedStress, values: CheckInStress.allCases)
            }
            Section { Label(saved ? "today.checkin.saved.detail" : "today.checkin.conservative", systemImage: saved ? "checkmark.circle.fill" : "shield.lefthalf.filled") }
            Section {
                Button("action.save") {
                    energy = stagedEnergy
                    soreness = stagedSoreness
                    stress = stagedStress
                    saved = true
                    dismiss()
                }
                .frame(maxWidth: .infinity, minHeight: 44)
                .buttonStyle(.borderedProminent)
                .tint(TodayPalette.teal)
                .accessibilityIdentifier("checkin-save")
                Button("today.checkin.skip") { dismiss() }
                    .frame(maxWidth: .infinity, minHeight: 44)
            }
        }
        .navigationTitle("today.checkin.sheet.title")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar { ToolbarItem(placement: .cancellationAction) { Button("action.cancel") { dismiss() } } }
        .accessibilityIdentifier("today-checkin-sheet")
    }
    @ViewBuilder private func menuRow<T: RawRepresentable & Identifiable & Hashable>(
        _ titleKey: String,
        identifier: String,
        selection: Binding<T>,
        values: [T]
    ) -> some View where T.RawValue == String {
        let valueKey = "today.checkin.value.\(selection.wrappedValue.rawValue)"
        if let title = TodayLocalization.value(titleKey), let selectedValue = TodayLocalization.value(valueKey) {
            Menu {
                ForEach(values) { value in
                    let optionKey = "today.checkin.value.\(value.rawValue)"
                    if let option = TodayLocalization.value(optionKey) {
                        Button {
                            selection.wrappedValue = value
                        } label: {
                            if value == selection.wrappedValue { Label(option, systemImage: "checkmark") }
                            else { Text(option) }
                        }
                        .accessibilityIdentifier("checkin-\(identifier)-\(value.rawValue)")
                    }
                }
            } label: {
                HStack(spacing: 12) {
                    Text(title).font(.body.weight(.semibold))
                    Spacer(minLength: 12)
                    Text(selectedValue).foregroundStyle(.secondary)
                    Image(systemName: "chevron.up.chevron.down").foregroundStyle(.secondary).accessibilityHidden(true)
                }
                .frame(maxWidth: .infinity, minHeight: 58, alignment: .leading)
                .contentShape(Rectangle())
            }
            .accessibilityLabel("\(title), \(selectedValue), \(TodayLocalization.value("today.checkin.optional.accessibility") ?? "")")
            .accessibilityHint(Text("today.checkin.menu.hint"))
            .accessibilityIdentifier("checkin-menu-\(identifier)")
        }
    }
}

private struct WhyPlanSheet: View {
    @Environment(\.dismiss) private var dismiss
    let partial: Bool
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                TodayCard {
                    Label("today.why.confidence", systemImage: "gauge.with.dots.needle.50percent").font(.caption.weight(.semibold)).foregroundStyle(TodayPalette.teal)
                    Text(partial ? "today.confidence.low" : "today.confidence.moderate").font(.title.bold())
                    Text("today.confidence.definition").foregroundStyle(.secondary)
                }.accessibilityElement(children: .combine).accessibilityIdentifier("why-confidence")
                Text("today.why.used").font(.title3.weight(.semibold)).accessibilityAddTraits(.isHeader)
                contributor("today.why.sleep", detail: "today.why.sleep.freshness", state: .used, identifier: "sleep")
                contributor(
                    partial ? "today.why.activity.unavailable" : "today.why.activity",
                    detail: "today.why.activity.freshness",
                    state: partial ? .notUsed : .used,
                    identifier: "activity"
                )
                contributor(
                    partial ? "today.why.overnight.excluded" : "today.why.overnight",
                    detail: "today.why.overnight.freshness",
                    state: partial ? .caution : .used,
                    identifier: "overnight"
                )
                contributor("today.why.checkin", detail: "today.why.checkin.freshness", state: .used, identifier: "checkin")
                Text("today.why.missing").font(.title3.weight(.semibold)).accessibilityAddTraits(.isHeader)
                TodayCard { Text(partial ? "today.why.missing.partial" : "today.why.missing.none") }
                Text("today.why.follows").font(.title3.weight(.semibold)).accessibilityAddTraits(.isHeader)
                TodayCard {
                    Label("today.why.observation", systemImage: "eye").font(.headline)
                    Text("today.why.observation.detail")
                    Label("today.why.recommendation", systemImage: "figure.walk.motion").font(.headline)
                    Text("today.plan.title")
                    Text("today.why.method").font(.footnote).foregroundStyle(.secondary)
                }
                WellnessFooter()
            }.padding()
        }.background(TodayPalette.background)
        .navigationTitle("today.plan.why")
        .toolbar { ToolbarItem(placement: .confirmationAction) { Button("action.done") { dismiss() } } }
        .accessibilityIdentifier("why-plan-sheet")
    }
    private enum ContributorState { case used, notUsed, caution }

    private func contributor(_ titleKey: String, detail: String, state: ContributorState, identifier: String) -> some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: contributorSymbol(state))
                .font(.title3)
                .foregroundStyle(state == .used ? TodayPalette.teal : state == .caution ? TodayPalette.caution : .secondary)
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 4) {
                Text(LocalizedStringKey(titleKey)).font(.headline)
                Text(LocalizedStringKey(detail)).font(.caption).foregroundStyle(.secondary)
            }
            Spacer(minLength: 0)
        }
        .padding(14)
        .frame(maxWidth: .infinity, minHeight: 58, alignment: .leading)
        .background(state == .used ? TodayPalette.elevated : TodayPalette.surface, in: RoundedRectangle(cornerRadius: 16))
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(state == .used ? TodayPalette.teal : state == .caution ? TodayPalette.caution : TodayPalette.border, lineWidth: 1)
        )
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(contributorAccessibilityLabel(titleKey, detailKey: detail, state: state))
        .accessibilityIdentifier("why-signal-\(identifier)-\(state == .used ? "used" : "not-used")")
    }

    private func contributorSymbol(_ state: ContributorState) -> String {
        switch state {
        case .used: "checkmark.circle.fill"
        case .notUsed: "minus.circle"
        case .caution: "clock.badge.exclamationmark"
        }
    }

    private func contributorAccessibilityLabel(_ titleKey: String, detailKey: String, state: ContributorState) -> String {
        let title = TodayLocalization.value(titleKey) ?? ""
        let detail = TodayLocalization.value(detailKey) ?? ""
        let stateKey = state == .used ? "today.why.signal.used.accessibility" : "today.why.signal.notUsed.accessibility"
        return "\(title). \(detail). \(TodayLocalization.value(stateKey) ?? "")"
    }
}

enum ContextChoice: String, CaseIterable, Identifiable {
    case travel, plannedRest, feelingUnwell, painInjury, unusualFatigue, noAdditional
    var id: String { rawValue }
    var isConservative: Bool { self != .noAdditional }
    var localizationKey: String { "today.context.\(rawValue)" }
    var symbol: String {
        switch self { case .travel: "airplane"; case .plannedRest: "bed.double"; case .feelingUnwell: "cross.case"; case .painInjury: "figure.walk"; case .unusualFatigue: "battery.25"; case .noAdditional: "nosign" }
    }
}

private struct ContextSheet: View {
    @Environment(\.dismiss) private var dismiss
    let committed: ContextChoice?
    let onApply: (ContextChoice) -> Void
    @State private var staged: ContextChoice?

    init(committed: ContextChoice?, onApply: @escaping (ContextChoice) -> Void) {
        self.committed = committed
        self.onApply = onApply
        _staged = State(initialValue: committed)
    }

    var body: some View {
        List {
            Section {
                Text("today.context.purpose")
                Text("today.context.privacy").foregroundStyle(.secondary)
            }
            Section {
                ForEach(ContextChoice.allCases) { choice in
                    if let label = TodayLocalization.value(choice.localizationKey) {
                        Button { staged = choice } label: {
                            HStack {
                                Label(label, systemImage: choice.symbol)
                                Spacer()
                                if staged == choice { Image(systemName: "checkmark").accessibilityLabel(Text("today.context.selected")) }
                            }
                            .frame(minHeight: 44)
                        }
                        .accessibilityAddTraits(staged == choice ? .isSelected : [])
                        .accessibilityIdentifier("context-option-\(choice.rawValue)")
                    }
                }
            }
            Section {
                Button("action.apply") {
                    guard let staged else { return }
                    onApply(staged)
                }
                .disabled(staged == nil)
                .frame(maxWidth: .infinity, minHeight: 44)
                .buttonStyle(.borderedProminent)
                .tint(TodayPalette.teal)
                .accessibilityIdentifier("context-apply")
            }
        }.navigationTitle("today.context.title").toolbar { ToolbarItem(placement: .cancellationAction) { Button("action.cancel") { dismiss() } } }
        .accessibilityIdentifier("context-sheet")
    }
}

private struct ConservativeOverrideSheet: View {
    @Environment(\.dismiss) private var dismiss
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                TodayCard {
                    Label("today.override.label", systemImage: "shield.lefthalf.filled").font(.caption.weight(.semibold)).foregroundStyle(TodayPalette.caution)
                    Text("today.override.title").font(.system(.title, design: .rounded).bold())
                    Text("today.override.detail").foregroundStyle(.secondary)
                }
                TodayCard { Text("today.override.boundary") }
                Button("today.override.keep") { dismiss() }.buttonStyle(.borderedProminent).tint(TodayPalette.teal).controlSize(.large).frame(maxWidth: .infinity)
                WellnessFooter()
            }.padding()
        }.background(TodayPalette.background).navigationTitle("today.override.navigation").accessibilityIdentifier("conservative-override-sheet")
    }
}

private struct AccessReviewSheet: View {
    @Environment(\.dismiss) private var dismiss
    let openCheckIn: () -> Void
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                TodayCard {
                    Label("today.access.optional", systemImage: "heart.slash").font(.caption.weight(.semibold)).foregroundStyle(TodayPalette.teal)
                    Text("today.access.title").font(.title.bold())
                    Text("today.access.detail").foregroundStyle(.secondary)
                }
                TodayCard { Text("today.access.settings").font(.headline); Text("health.notEnabled.boundary").foregroundStyle(.secondary) }
                Button("today.access.checkin", action: openCheckIn).buttonStyle(.borderedProminent).tint(TodayPalette.teal).controlSize(.large)
                WellnessFooter()
            }.padding()
        }.background(TodayPalette.background).navigationTitle("today.access.navigation")
        .toolbar { ToolbarItem(placement: .confirmationAction) { Button("action.done") { dismiss() } } }
        .accessibilityIdentifier("access-review-sheet")
    }
}

private struct NutritionSheet: View {
    @Environment(\.dismiss) private var dismiss
    @Binding var selected: Set<String>
    private let values = ["regular", "produce", "protein", "hydration"]
    var body: some View {
        Form {
            Section { Text("today.nutrition.optional").foregroundStyle(.secondary) }
            Section {
                ForEach(values, id: \.self) { value in
                    Button { if selected.contains(value) { selected.remove(value) } else { selected.insert(value) } } label: {
                        Label(LocalizedStringKey("today.nutrition.\(value)"), systemImage: selected.contains(value) ? "checkmark.circle.fill" : "circle").frame(minHeight: 44)
                    }.accessibilityAddTraits(selected.contains(value) ? .isSelected : [])
                }
            }
            Section { Text("today.nutrition.boundary").foregroundStyle(.secondary) }
            Section {
                Button("action.save") { dismiss() }.buttonStyle(.borderedProminent).tint(TodayPalette.teal).frame(maxWidth: .infinity, minHeight: 44)
                Button("today.nutrition.notToday") { selected.removeAll(); dismiss() }.frame(maxWidth: .infinity, minHeight: 44).accessibilityIdentifier("nutrition-not-today")
            }
        }.navigationTitle("today.nutrition.sheet.title")
        .toolbar { ToolbarItem(placement: .cancellationAction) { Button("action.cancel") { dismiss() } } }
        .accessibilityIdentifier("nutrition-sheet")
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
