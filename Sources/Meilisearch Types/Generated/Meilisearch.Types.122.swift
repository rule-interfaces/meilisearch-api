public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComputedFacets: Hashable, Sendable, JSON.Coded {
        public var distribution: [String: [String: Int64]]
        public var stats: [String: Meilisearch.FacetStats]

        public init(distribution: [String: [String: Int64]], stats: [String: Meilisearch.FacetStats]) {
            self.distribution = distribution
            self.stats = stats
        }
    }
}
