import SwiftData

@Model
final class SyntheticFixtureMarker {
    @Attribute(.unique) var identifier: String

    init(identifier: String) {
        self.identifier = identifier
    }
}

enum PersistenceContainerFactory {
    static func inMemory() throws -> ModelContainer {
        let configuration = ModelConfiguration(isStoredInMemoryOnly: true)
        return try ModelContainer(for: SyntheticFixtureMarker.self, configurations: configuration)
    }
}
