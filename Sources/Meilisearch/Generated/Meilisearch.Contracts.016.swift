import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Meilisearch_Types

extension MeilisearchContracts.API.Indexes.Documents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Fetch: Fetch.Interface, Sendable {
        public protocol Interface {
            func create(indexUid: String, _ request: MeilisearchContracts.API.Indexes.Documents.Fetch.Request.Create) async throws(Meilisearch.Failure) -> Meilisearch.ValuePage
        }
    }
}

extension MeilisearchContracts.API.Indexes.Documents.Fetch: HTTP.Interface {}

extension MeilisearchContracts.API.Indexes.Documents.Fetch.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "indexes"
        \.indexUid
        "documents/fetch"
        HTTP.Body.json(MeilisearchContracts.API.Indexes.Documents.Fetch.Request.Create.self)
    }
}

extension MeilisearchContracts.API.Indexes.Documents.Fetch {
    public enum Request {}
}

extension MeilisearchContracts.API.Indexes.Documents.Fetch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var offset: Int64?
        public var limit: Int64?
        public var fields: [String]?
        @Named("retrieveVectors")
        public var retrieveVectors: Bool?
        public var ids: [String]?
        public var filter: JSON?
        public var sort: [String]?
        @Named("useNetwork")
        public var useNetwork: Bool?

        public init(
            offset: Int64? = nil,
            limit: Int64? = nil,
            fields: [String]? = nil,
            retrieveVectors: Bool? = nil,
            ids: [String]? = nil,
            filter: JSON? = nil,
            sort: [String]? = nil,
            useNetwork: Bool? = nil
        ) {
            self.offset = offset
            self.limit = limit
            self.fields = fields
            self.retrieveVectors = retrieveVectors
            self.ids = ids
            self.filter = filter
            self.sort = sort
            self.useNetwork = useNetwork
        }
    }
}
