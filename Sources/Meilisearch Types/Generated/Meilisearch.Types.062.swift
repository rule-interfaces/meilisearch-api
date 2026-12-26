public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FederatedSearchResult: Hashable, Sendable, JSON.Coded {
        public var hits: [Meilisearch.SearchHit]
        @Named("processingTimeMs")
        public var processingTimeMs: Int64
        @Named("queryVectors")
        public var queryVectors: [String: [Double]]?
        @Named("facetDistribution")
        public var facetDistribution: [String: [String: Int64]]?
        @Named("facetStats")
        public var facetStats: [String: Meilisearch.FacetStats]?
        @Named("facetsByIndex")
        public var facetsByIndex: [String: Meilisearch.ComputedFacets]?
        @Named("requestUid")
        public var requestUid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var metadata: [Meilisearch.SearchMetadata]?
        @Named("remoteErrors")
        public var remoteErrors: [String: Meilisearch.ResponseError]?
        @Named("semanticHitCount")
        public var semanticHitCount: Int64?
        @Named("performanceDetails")
        public var performanceDetails: JSON?
        @Named("hitsPerPage")
        public var hitsPerPage: Int64?
        public var page: Int64?
        @Named("totalPages")
        public var totalPages: Int64?
        @Named("totalHits")
        public var totalHits: Int64?
        public var limit: Int64?
        public var offset: Int64?
        @Named("estimatedTotalHits")
        public var estimatedTotalHits: Int64?

        public init(
            hits: [Meilisearch.SearchHit],
            processingTimeMs: Int64,
            queryVectors: [String: [Double]]? = nil,
            facetDistribution: [String: [String: Int64]]? = nil,
            facetStats: [String: Meilisearch.FacetStats]? = nil,
            facetsByIndex: [String: Meilisearch.ComputedFacets]? = nil,
            requestUid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            metadata: [Meilisearch.SearchMetadata]? = nil,
            remoteErrors: [String: Meilisearch.ResponseError]? = nil,
            semanticHitCount: Int64? = nil,
            performanceDetails: JSON? = nil,
            hitsPerPage: Int64? = nil,
            page: Int64? = nil,
            totalPages: Int64? = nil,
            totalHits: Int64? = nil,
            limit: Int64? = nil,
            offset: Int64? = nil,
            estimatedTotalHits: Int64? = nil
        ) {
            self.hits = hits
            self.processingTimeMs = processingTimeMs
            self.queryVectors = queryVectors
            self.facetDistribution = facetDistribution
            self.facetStats = facetStats
            self.facetsByIndex = facetsByIndex
            self.requestUid = requestUid
            self.metadata = metadata
            self.remoteErrors = remoteErrors
            self.semanticHitCount = semanticHitCount
            self.performanceDetails = performanceDetails
            self.hitsPerPage = hitsPerPage
            self.page = page
            self.totalPages = totalPages
            self.totalHits = totalHits
            self.limit = limit
            self.offset = offset
            self.estimatedTotalHits = estimatedTotalHits
        }
    }
}
