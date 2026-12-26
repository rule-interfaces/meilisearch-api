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
    public struct Mcp: Mcp.Interface, Sendable {
        public protocol Interface {
            func create(_ request: MeilisearchContracts.API.Mcp.Request.Create) async throws(Meilisearch.Failure) -> Meilisearch.McpResponse
        }
    }
}

extension MeilisearchContracts.API.Mcp: HTTP.Interface {}

extension MeilisearchContracts.API.Mcp.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "mcp"
        HTTP.Body.json(MeilisearchContracts.API.Mcp.Request.Create.self)
    }
}

extension MeilisearchContracts.API.Mcp {
    public enum Request {}
}

extension MeilisearchContracts.API.Mcp.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var jsonrpc: String
        public var id: Meilisearch.RequestId
        public var method: String
        public var params: Meilisearch.ParamsWithMeta

        public init(jsonrpc: String, id: Meilisearch.RequestId, method: String, params: Meilisearch.ParamsWithMeta) {
            self.jsonrpc = jsonrpc
            self.id = id
            self.method = method
            self.params = params
        }
    }
}
