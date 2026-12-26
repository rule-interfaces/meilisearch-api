import Coder_Macros
public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaginationSettings: Hashable, Sendable, JSON.Coded {
        @Named("maxTotalHits")
        public var maxTotalHits: Int64?

        public init(maxTotalHits: Int64? = nil) {
            self.maxTotalHits = maxTotalHits
        }
    }
}
