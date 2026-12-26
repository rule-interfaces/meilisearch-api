import Coder_Macros
public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilterableAttributesFeatures: Hashable, Sendable, JSON.Coded {
        @Named("facetSearch")
        public var facetSearch: Bool?
        public var filter: Meilisearch.FilterFeatures?

        public init(facetSearch: Bool? = nil, filter: Meilisearch.FilterFeatures? = nil) {
            self.facetSearch = facetSearch
            self.filter = filter
        }
    }
}
