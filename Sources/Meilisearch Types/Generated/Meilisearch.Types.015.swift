public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Chats: Hashable, Sendable, JSON.Coded {
        public var results: [Meilisearch.Chat]
        public var offset: Int64
        public var limit: Int64
        public var total: Int64

        public init(results: [Meilisearch.Chat], offset: Int64, limit: Int64, total: Int64) {
            self.results = results
            self.offset = offset
            self.limit = limit
            self.total = total
        }
    }
}
