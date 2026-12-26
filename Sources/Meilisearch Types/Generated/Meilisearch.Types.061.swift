public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchResults: Hashable, Sendable, JSON.Coded {
        public var results: [Meilisearch.SearchResultWithIndex]

        public init(results: [Meilisearch.SearchResultWithIndex]) {
            self.results = results
        }
    }
}
