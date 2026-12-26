public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import Meilisearch_Types

extension MeilisearchContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Metrics: Metrics.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Meilisearch.Failure) -> String
        }
    }
}

extension MeilisearchContracts.API.Metrics: HTTP.Interface {}

extension MeilisearchContracts.API.Metrics.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "metrics"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Meilisearch.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Meilisearch.Failure.refusal)
    }
}
