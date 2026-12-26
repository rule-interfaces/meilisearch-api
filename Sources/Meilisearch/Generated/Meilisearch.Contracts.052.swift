public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Meilisearch_Types

extension MeilisearchContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MultiSearch: MultiSearch.Interface, Sendable {
        public protocol Interface {
            func create(_ request: MeilisearchContracts.API.MultiSearch.Request.Create) async throws(Meilisearch.Failure) -> MeilisearchContracts.API.MultiSearch.Reply.Create
        }
    }
}

extension MeilisearchContracts.API.MultiSearch: HTTP.Interface {}

extension MeilisearchContracts.API.MultiSearch.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "multi-search"
        HTTP.Body.json(MeilisearchContracts.API.MultiSearch.Request.Create.self)
    }
}

extension MeilisearchContracts.API.MultiSearch {
    public enum Request {}
}

extension MeilisearchContracts.API.MultiSearch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var queries: [Meilisearch.SearchQueryWithIndex]
        public var federation: Meilisearch.Federation?

        public init(queries: [Meilisearch.SearchQueryWithIndex], federation: Meilisearch.Federation? = nil) {
            self.queries = queries
            self.federation = federation
        }
    }
}

extension MeilisearchContracts.API.MultiSearch {
    public enum Reply {}
}

extension MeilisearchContracts.API.MultiSearch.Reply {
    public enum Create: Hashable, Sendable, JSON.Coded {
        indirect case searchResults(Meilisearch.SearchResults)
        indirect case federatedSearchResult(Meilisearch.FederatedSearchResult)
        case other(JSON)
    }
}

extension MeilisearchContracts.API.MultiSearch.Reply.Create {
    public static var coder: Meilisearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Meilisearch.has(json, ["hits", "processingTimeMs"]) { return .federatedSearchResult(try Meilisearch.FederatedSearchResult.coder.parse(json: json)) }
                if json.isObject && Meilisearch.has(json, ["results"]) { return .searchResults(try Meilisearch.SearchResults.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .searchResults(let value): try Meilisearch.SearchResults.coder.json(value)
                case .federatedSearchResult(let value): try Meilisearch.FederatedSearchResult.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
