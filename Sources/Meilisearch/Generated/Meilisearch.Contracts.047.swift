public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Meilisearch_Types

extension MeilisearchContracts.API.Logs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stderr: Stderr.Interface, Sendable {
        public protocol Interface {
            func create(_ request: MeilisearchContracts.API.Logs.Stderr.Request.Create) async throws(Meilisearch.Failure)
        }
    }
}

extension MeilisearchContracts.API.Logs.Stderr: HTTP.Interface {}

extension MeilisearchContracts.API.Logs.Stderr.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "logs/stderr"
        HTTP.Body.json(MeilisearchContracts.API.Logs.Stderr.Request.Create.self)
    }
}

extension MeilisearchContracts.API.Logs.Stderr {
    public enum Request {}
}

extension MeilisearchContracts.API.Logs.Stderr.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var target: String?

        public init(target: String? = nil) {
            self.target = target
        }
    }
}
