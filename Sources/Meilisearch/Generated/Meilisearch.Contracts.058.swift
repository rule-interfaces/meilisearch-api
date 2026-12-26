public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Meilisearch_Types

extension MeilisearchContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SwapIndexes: SwapIndexes.Interface, Sendable {
        public protocol Interface {
            func create(_ request: [Meilisearch.SwapIndexesPayload]) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView
        }
    }
}

extension MeilisearchContracts.API.SwapIndexes: HTTP.Interface {}

extension MeilisearchContracts.API.SwapIndexes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "swap-indexes"
        HTTP.Body.json([Meilisearch.SwapIndexesPayload].self)
    }
}
