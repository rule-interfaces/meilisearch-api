public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Meilisearch_Types

extension MeilisearchContracts.API.Tasks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Compact: Compact.Interface, Sendable {
        public protocol Interface {
            func create() async throws(Meilisearch.Failure) -> Meilisearch.TaskCompactionSummary
        }
    }
}

extension MeilisearchContracts.API.Tasks.Compact: HTTP.Interface {}

extension MeilisearchContracts.API.Tasks.Compact.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "tasks/compact"
    }
}
