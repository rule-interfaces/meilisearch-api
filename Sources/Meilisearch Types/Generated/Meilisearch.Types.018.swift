import Coder_Macros
public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DynamicSearchRuleTarget: Hashable, Sendable, JSON.Coded {
        @Named("taskUids")
        public var taskUids: [Int64]
        @Named("needsProcessing")
        public var needsProcessing: Bool
        public var current: Meilisearch.DynamicSearchRuleUpdateRequest?
        public var target: Meilisearch.DynamicSearchRuleUpdateRequest?

        public init(taskUids: [Int64], needsProcessing: Bool, current: Meilisearch.DynamicSearchRuleUpdateRequest? = nil, target: Meilisearch.DynamicSearchRuleUpdateRequest? = nil) {
            self.taskUids = taskUids
            self.needsProcessing = needsProcessing
            self.current = current
            self.target = target
        }
    }
}
