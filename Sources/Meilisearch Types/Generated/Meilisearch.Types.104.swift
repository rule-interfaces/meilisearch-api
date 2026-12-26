public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchMetadata: Hashable, Sendable, JSON.Coded {
        @Named("queryUid")
        public var queryUid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("indexUid")
        public var indexUid: String
        public var query: String?
        @Named("primaryKey")
        public var primaryKey: String?
        public var remote: String?
        @Named("inlineRuleConditionOutcomes")
        public var inlineRuleConditionOutcomes: Meilisearch.ConditionOutcomes?

        public init(
            queryUid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            indexUid: String,
            query: String? = nil,
            primaryKey: String? = nil,
            remote: String? = nil,
            inlineRuleConditionOutcomes: Meilisearch.ConditionOutcomes? = nil
        ) {
            self.queryUid = queryUid
            self.indexUid = indexUid
            self.query = query
            self.primaryKey = primaryKey
            self.remote = remote
            self.inlineRuleConditionOutcomes = inlineRuleConditionOutcomes
        }
    }
}
