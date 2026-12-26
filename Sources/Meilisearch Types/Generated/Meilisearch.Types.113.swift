public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldRankingRuleConfig: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var order: [String]?

        public init(enabled: Bool, order: [String]? = nil) {
            self.enabled = enabled
            self.order = order
        }
    }
}
