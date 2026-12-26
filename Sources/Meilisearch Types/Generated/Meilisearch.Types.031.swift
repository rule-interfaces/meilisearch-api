public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InlineDynamicSearchRule: Hashable, Sendable, JSON.Coded {
        public var uid: String
        public var precedence: Int64?
        public var active: Bool?
        public var conditions: Meilisearch.Conditions?
        public var actions: Meilisearch.RuleActions?

        public init(uid: String, precedence: Int64? = nil, active: Bool? = nil, conditions: Meilisearch.Conditions? = nil, actions: Meilisearch.RuleActions? = nil) {
            self.uid = uid
            self.precedence = precedence
            self.active = active
            self.conditions = conditions
            self.actions = actions
        }
    }
}
