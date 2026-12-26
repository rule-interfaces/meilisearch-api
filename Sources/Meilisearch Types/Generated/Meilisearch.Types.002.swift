public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllBatches: Hashable, Sendable, JSON.Coded {
        public var results: [Meilisearch.BatchView]
        public var total: Int64
        public var limit: Int64
        public var from: Int64?
        public var next: Int64?

        public init(results: [Meilisearch.BatchView], total: Int64, limit: Int64, from: Int64? = nil, next: Int64? = nil) {
            self.results = results
            self.total = total
            self.limit = limit
            self.from = from
            self.next = next
        }
    }
}
