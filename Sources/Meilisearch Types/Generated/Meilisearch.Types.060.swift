import Coder_Macros
public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Federation: Hashable, Sendable, JSON.Coded {
        public var limit: Int64?
        public var offset: Int64?
        public var page: Int64?
        @Named("hitsPerPage")
        public var hitsPerPage: Int64?
        @Named("facetsByIndex")
        public var facetsByIndex: [String: [String]]?
        @Named("mergeFacets")
        public var mergeFacets: Meilisearch.MergeFacets?
        public var distinct: String?
        @Named("showPerformanceDetails")
        public var showPerformanceDetails: Bool?
        public var personalize: Meilisearch.Personalize?

        public init(
            limit: Int64? = nil,
            offset: Int64? = nil,
            page: Int64? = nil,
            hitsPerPage: Int64? = nil,
            facetsByIndex: [String: [String]]? = nil,
            mergeFacets: Meilisearch.MergeFacets? = nil,
            distinct: String? = nil,
            showPerformanceDetails: Bool? = nil,
            personalize: Meilisearch.Personalize? = nil
        ) {
            self.limit = limit
            self.offset = offset
            self.page = page
            self.hitsPerPage = hitsPerPage
            self.facetsByIndex = facetsByIndex
            self.mergeFacets = mergeFacets
            self.distinct = distinct
            self.showPerformanceDetails = showPerformanceDetails
            self.personalize = personalize
        }
    }
}
