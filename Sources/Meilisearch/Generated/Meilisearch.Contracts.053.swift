public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Meilisearch_Types

extension MeilisearchContracts.API.Network {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Control: Control.Interface, Sendable {
        public protocol Interface {
            func create(_ request: MeilisearchContracts.API.Network.Control.Request.Create) async throws(Meilisearch.Failure)
        }
    }
}

extension MeilisearchContracts.API.Network.Control: HTTP.Interface {}

extension MeilisearchContracts.API.Network.Control.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "network/control"
        HTTP.Body.json(MeilisearchContracts.API.Network.Control.Request.Create.self)
    }
}

extension MeilisearchContracts.API.Network.Control {
    public enum Request {}
}

extension MeilisearchContracts.API.Network.Control.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var origin: Meilisearch.Origin
        public var message: Meilisearch.Message

        public init(origin: Meilisearch.Origin, message: Meilisearch.Message) {
            self.origin = origin
            self.message = message
        }
    }
}
