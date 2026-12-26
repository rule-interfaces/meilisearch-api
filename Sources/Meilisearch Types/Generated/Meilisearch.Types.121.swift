public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchResultWithIndex: Hashable, Sendable, JSON.Coded {
        public var hits: [Meilisearch.SearchHit]
        public var query: String
        @Named("processingTimeMs")
        public var processingTimeMs: Int64
        @Named("indexUid")
        public var indexUid: String
        @Named("queryVector")
        public var queryVector: [Double]?
        @Named("facetDistribution")
        public var facetDistribution: JSON?
        @Named("facetStats")
        public var facetStats: [String: Meilisearch.FacetStats]?
        @Named("requestUid")
        public var requestUid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var metadata: Meilisearch.SearchMetadata?
        @Named("performanceDetails")
        public var performanceDetails: JSON?
        @Named("remoteErrors")
        public var remoteErrors: [String: Meilisearch.ResponseError]?
        @Named("semanticHitCount")
        public var semanticHitCount: Int64?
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
            query: String,
            processingTimeMs: Int64,
            indexUid: String,
            queryVector: [Double]? = nil,
            facetDistribution: JSON? = nil,
            facetStats: [String: Meilisearch.FacetStats]? = nil,
            requestUid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            metadata: Meilisearch.SearchMetadata? = nil,
            performanceDetails: JSON? = nil,
            remoteErrors: [String: Meilisearch.ResponseError]? = nil,
            semanticHitCount: Int64? = nil,
            hitsPerPage: Int64? = nil,
            page: Int64? = nil,
            totalPages: Int64? = nil,
            totalHits: Int64? = nil,
            limit: Int64? = nil,
            offset: Int64? = nil,
            estimatedTotalHits: Int64? = nil
        ) {
            self.hits = hits
            self.query = query
            self.processingTimeMs = processingTimeMs
            self.indexUid = indexUid
            self.queryVector = queryVector
            self.facetDistribution = facetDistribution
            self.facetStats = facetStats
            self.requestUid = requestUid
            self.metadata = metadata
            self.performanceDetails = performanceDetails
            self.remoteErrors = remoteErrors
            self.semanticHitCount = semanticHitCount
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
