import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Meilisearch_Types

extension MeilisearchContracts.API.Indexes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Similar: Similar.Interface, Sendable {
        public protocol Interface {
            func get(indexUid: String, _ query: MeilisearchContracts.API.Indexes.Similar.Request.GetQuery) async throws(Meilisearch.Failure) -> Meilisearch.SimilarResult
            func create(indexUid: String, _ request: MeilisearchContracts.API.Indexes.Similar.Request.Create) async throws(Meilisearch.Failure) -> Meilisearch.SimilarResult
        }
    }
}

extension MeilisearchContracts.API.Indexes.Similar: HTTP.Interface {}

extension MeilisearchContracts.API.Indexes.Similar.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "indexes"
        \.indexUid
        "similar"
        HTTP.Query.form(MeilisearchContracts.API.Indexes.Similar.Request.GetQuery.self)
    }
}

extension MeilisearchContracts.API.Indexes.Similar.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "indexes"
        \.indexUid
        "similar"
        HTTP.Body.json(MeilisearchContracts.API.Indexes.Similar.Request.Create.self)
    }
}

extension MeilisearchContracts.API.Indexes.Similar {
    public enum Request {}
}

extension MeilisearchContracts.API.Indexes.Similar.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var id: String
        public var embedder: String
        public var offset: Int64?
        public var limit: Int64?
        @Named("attributesToRetrieve")
        public var attributesToRetrieve: [String]?
        @Named("retrieveVectors")
        public var retrieveVectors: Bool?
        public var filter: String?
        @Named("showRankingScore")
        public var showRankingScore: Bool?
        @Named("showRankingScoreDetails")
        public var showRankingScoreDetails: Bool?
        @Named("showPerformanceDetails")
        public var showPerformanceDetails: Bool?
        @Named("rankingScoreThreshold")
        public var rankingScoreThreshold: Double?

        public init(
            id: String,
            embedder: String,
            offset: Int64? = nil,
            limit: Int64? = nil,
            attributesToRetrieve: [String]? = nil,
            retrieveVectors: Bool? = nil,
            filter: String? = nil,
            showRankingScore: Bool? = nil,
            showRankingScoreDetails: Bool? = nil,
            showPerformanceDetails: Bool? = nil,
            rankingScoreThreshold: Double? = nil
        ) {
            self.id = id
            self.embedder = embedder
            self.offset = offset
            self.limit = limit
            self.attributesToRetrieve = attributesToRetrieve
            self.retrieveVectors = retrieveVectors
            self.filter = filter
            self.showRankingScore = showRankingScore
            self.showRankingScoreDetails = showRankingScoreDetails
            self.showPerformanceDetails = showPerformanceDetails
            self.rankingScoreThreshold = rankingScoreThreshold
        }
    }
}

extension MeilisearchContracts.API.Indexes.Similar.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var embedder: String
        public var offset: Int64?
        public var limit: Int64?
        public var filter: JSON?
        @Named("attributesToRetrieve")
        public var attributesToRetrieve: [String]?
        @Named("retrieveVectors")
        public var retrieveVectors: Bool?
        @Named("showRankingScore")
        public var showRankingScore: Bool?
        @Named("showRankingScoreDetails")
        public var showRankingScoreDetails: Bool?
        @Named("showPerformanceDetails")
        public var showPerformanceDetails: Bool?
        @Named("rankingScoreThreshold")
        public var rankingScoreThreshold: Double?

        public init(
            id: String,
            embedder: String,
            offset: Int64? = nil,
            limit: Int64? = nil,
            filter: JSON? = nil,
            attributesToRetrieve: [String]? = nil,
            retrieveVectors: Bool? = nil,
            showRankingScore: Bool? = nil,
            showRankingScoreDetails: Bool? = nil,
            showPerformanceDetails: Bool? = nil,
            rankingScoreThreshold: Double? = nil
        ) {
            self.id = id
            self.embedder = embedder
            self.offset = offset
            self.limit = limit
            self.filter = filter
            self.attributesToRetrieve = attributesToRetrieve
            self.retrieveVectors = retrieveVectors
            self.showRankingScore = showRankingScore
            self.showRankingScoreDetails = showRankingScoreDetails
            self.showPerformanceDetails = showPerformanceDetails
            self.rankingScoreThreshold = rankingScoreThreshold
        }
    }
}
