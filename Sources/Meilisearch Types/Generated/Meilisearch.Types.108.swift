public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FacetValueHit: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var count: Int64

        public init(value: String, count: Int64) {
            self.value = value
            self.count = count
        }
    }
}
