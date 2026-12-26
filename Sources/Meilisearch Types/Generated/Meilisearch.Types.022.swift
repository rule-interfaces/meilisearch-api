public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Conditions: Hashable, Sendable, JSON.Coded {
        public var time: Meilisearch.TimeCondition?
        public var query: Meilisearch.QueryCondition?
        public var filter: Meilisearch.FilterCondition?

        public init(time: Meilisearch.TimeCondition? = nil, query: Meilisearch.QueryCondition? = nil, filter: Meilisearch.FilterCondition? = nil) {
            self.time = time
            self.query = query
            self.filter = filter
        }
    }
}
