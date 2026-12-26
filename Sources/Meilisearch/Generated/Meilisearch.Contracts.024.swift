public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Meilisearch_Types

extension MeilisearchContracts.API.Indexes.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FacetSearch: FacetSearch.Interface, Sendable {
        public protocol Interface {
            func get(indexUid: String) async throws(Meilisearch.Failure) -> Bool
            func replace(indexUid: String, _ request: Bool) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView
            func delete(indexUid: String) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView
        }
    }
}

extension MeilisearchContracts.API.Indexes.Settings.FacetSearch: HTTP.Interface {}

extension MeilisearchContracts.API.Indexes.Settings.FacetSearch.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "indexes"
        \.indexUid
        "settings/facet-search"
    }
}

extension MeilisearchContracts.API.Indexes.Settings.FacetSearch.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "indexes"
        \.indexUid
        "settings/facet-search"
        HTTP.Body.json(Bool.self)
    }
}

extension MeilisearchContracts.API.Indexes.Settings.FacetSearch.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "indexes"
        \.indexUid
        "settings/facet-search"
    }
}
