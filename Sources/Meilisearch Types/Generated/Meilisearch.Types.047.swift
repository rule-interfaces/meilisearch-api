import Coder_Macros
public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SimilarResult: Hashable, Sendable, JSON.Coded {
        public var hits: [Meilisearch.SearchHit]
        public var id: String
        @Named("processingTimeMs")
        public var processingTimeMs: Int64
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
            id: String,
            processingTimeMs: Int64,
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
            self.id = id
            self.processingTimeMs = processingTimeMs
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
