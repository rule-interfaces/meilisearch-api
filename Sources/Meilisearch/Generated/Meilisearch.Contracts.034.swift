public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Meilisearch_Types

extension MeilisearchContracts.API.Indexes.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SearchCutoffMs: SearchCutoffMs.Interface, Sendable {
        public protocol Interface {
            func get(indexUid: String) async throws(Meilisearch.Failure) -> Int64?
            func replace(indexUid: String, _ request: Int64) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView
            func delete(indexUid: String) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView
        }
    }
}

extension MeilisearchContracts.API.Indexes.Settings.SearchCutoffMs: HTTP.Interface {}

extension MeilisearchContracts.API.Indexes.Settings.SearchCutoffMs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "indexes"
        \.indexUid
        "settings/search-cutoff-ms"
    }
}

extension MeilisearchContracts.API.Indexes.Settings.SearchCutoffMs.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "indexes"
        \.indexUid
        "settings/search-cutoff-ms"
        HTTP.Body.json(Int64.self)
    }
}

extension MeilisearchContracts.API.Indexes.Settings.SearchCutoffMs.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "indexes"
        \.indexUid
        "settings/search-cutoff-ms"
    }
}
