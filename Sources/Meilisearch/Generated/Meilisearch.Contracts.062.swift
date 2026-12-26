public import Byte
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import Meilisearch_Types

extension MeilisearchContracts.API.Tasks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Documents: Documents.Interface, Sendable {
        public protocol Interface {
            func get(taskId: Int64) async throws(Meilisearch.Failure) -> [Byte]
        }
    }
}

extension MeilisearchContracts.API.Tasks.Documents: HTTP.Interface {}

extension MeilisearchContracts.API.Tasks.Documents.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "tasks"
        \.taskId
        "documents"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Meilisearch.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Meilisearch.Failure.refusal)
    }
}
