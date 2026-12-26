public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValuePage: Hashable, Sendable, JSON.Coded {
        public var results: [JSON]
        public var offset: Int64
        public var limit: Int64
        public var total: Int64

        public init(results: [JSON], offset: Int64, limit: Int64, total: Int64) {
            self.results = results
            self.offset = offset
            self.limit = limit
            self.total = total
        }
    }
}
