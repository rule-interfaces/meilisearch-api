import Coder_Macros
public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DynamicSearchRules: Hashable, Sendable, JSON.Coded {
        public var results: [Meilisearch.DynamicSearchRuleNeedsProcessing]
        public var offset: Int64
        public var limit: Int64
        public var total: Int64
        @Named("totalRuleCount")
        public var totalRuleCount: Int64?
        @Named("targetTotalRuleCount")
        public var targetTotalRuleCount: Int64?
        @Named("needsProcessing")
        public var needsProcessing: Bool?
        @Named("taskUids")
        public var taskUids: [Int64]?

        public init(
            results: [Meilisearch.DynamicSearchRuleNeedsProcessing],
            offset: Int64,
            limit: Int64,
            total: Int64,
            totalRuleCount: Int64? = nil,
            targetTotalRuleCount: Int64? = nil,
            needsProcessing: Bool? = nil,
            taskUids: [Int64]? = nil
        ) {
            self.results = results
            self.offset = offset
            self.limit = limit
            self.total = total
            self.totalRuleCount = totalRuleCount
            self.targetTotalRuleCount = targetTotalRuleCount
            self.needsProcessing = needsProcessing
            self.taskUids = taskUids
        }
    }
}
