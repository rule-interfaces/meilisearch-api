public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListRulesFilter: Hashable, Sendable, JSON.Coded {
        public var query: String?
        public var active: Bool?

        public init(query: String? = nil, active: Bool? = nil) {
            self.query = query
            self.active = active
        }
    }
}
