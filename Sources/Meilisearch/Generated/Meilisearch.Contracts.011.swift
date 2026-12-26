import Coder_Macros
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
    public struct Export: Export.Interface, Sendable {
        public protocol Interface {
            func create(_ request: MeilisearchContracts.API.Export.Request.Create) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView
        }
    }
}

extension MeilisearchContracts.API.Export: HTTP.Interface {}

extension MeilisearchContracts.API.Export.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "export"
        HTTP.Body.json(MeilisearchContracts.API.Export.Request.Create.self)
    }
}

extension MeilisearchContracts.API.Export {
    public enum Request {}
}

extension MeilisearchContracts.API.Export.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var url: String
        @Named("apiKey")
        public var apiKey: String?
        @Named("payloadSize")
        public var payloadSize: String?
        public var indexes: [String: Meilisearch.ExportIndexSettings]?

        public init(url: String, apiKey: String? = nil, payloadSize: String? = nil, indexes: [String: Meilisearch.ExportIndexSettings]? = nil) {
            self.url = url
            self.apiKey = apiKey
            self.payloadSize = payloadSize
            self.indexes = indexes
        }
    }
}
