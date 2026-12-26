public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SwapIndexesPayload: Hashable, Sendable, JSON.Coded {
        public var indexes: [String]
        public var rename: Bool?

        public init(indexes: [String], rename: Bool? = nil) {
            self.indexes = indexes
            self.rename = rename
        }
    }
}
