public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DynamicSearchRuleNeedsProcessing: Hashable, Sendable, JSON.Coded {
        public var uid: String
        public var description: String?
        @Named("lastUpdatedAt")
        public var lastUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var precedence: Int64?
        public var active: Bool?
        public var conditions: Meilisearch.Conditions?
        public var actions: Meilisearch.RuleActions?
        @Named("needsProcessing")
        public var needsProcessing: Bool?

        public init(
            uid: String,
            description: String? = nil,
            lastUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            precedence: Int64? = nil,
            active: Bool? = nil,
            conditions: Meilisearch.Conditions? = nil,
            actions: Meilisearch.RuleActions? = nil,
            needsProcessing: Bool? = nil
        ) {
            self.uid = uid
            self.description = description
            self.lastUpdatedAt = lastUpdatedAt
            self.precedence = precedence
            self.active = active
            self.conditions = conditions
            self.actions = actions
            self.needsProcessing = needsProcessing
        }
    }
}
