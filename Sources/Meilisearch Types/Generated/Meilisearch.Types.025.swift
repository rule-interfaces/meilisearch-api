import Coder_Macros
public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExportIndexSettings: Hashable, Sendable, JSON.Coded {
        public var filter: String?
        @Named("overrideSettings")
        public var overrideSettings: Bool?

        public init(filter: String? = nil, overrideSettings: Bool? = nil) {
            self.filter = filter
            self.overrideSettings = overrideSettings
        }
    }
}
