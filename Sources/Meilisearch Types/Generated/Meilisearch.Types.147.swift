public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilterFeatures: Hashable, Sendable, JSON.Coded {
        public var equality: Bool?
        public var comparison: Bool?

        public init(equality: Bool? = nil, comparison: Bool? = nil) {
            self.equality = equality
            self.comparison = comparison
        }
    }
}
