import Coder_Macros
public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FacetSearchResult: Hashable, Sendable, JSON.Coded {
        @Named("facetHits")
        public var facetHits: [Meilisearch.FacetValueHit]
        @Named("processingTimeMs")
        public var processingTimeMs: Int64
        @Named("facetQuery")
        public var facetQuery: String?
        @Named("remoteErrors")
        public var remoteErrors: [String: Meilisearch.ResponseError]?

        public init(facetHits: [Meilisearch.FacetValueHit], processingTimeMs: Int64, facetQuery: String? = nil, remoteErrors: [String: Meilisearch.ResponseError]? = nil) {
            self.facetHits = facetHits
            self.processingTimeMs = processingTimeMs
            self.facetQuery = facetQuery
            self.remoteErrors = remoteErrors
        }
    }
}
