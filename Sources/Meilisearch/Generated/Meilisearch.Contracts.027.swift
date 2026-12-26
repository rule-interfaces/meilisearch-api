public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Meilisearch_Types

extension MeilisearchContracts.API.Indexes.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ForeignKeys: ForeignKeys.Interface, Sendable {
        public protocol Interface {
            func list(indexUid: String) async throws(Meilisearch.Failure) -> [Meilisearch.ForeignKey]
            func replace(indexUid: String, _ request: [Meilisearch.ForeignKey]) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView
            func delete(indexUid: String) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView
        }
    }
}

extension MeilisearchContracts.API.Indexes.Settings.ForeignKeys: HTTP.Interface {}

extension MeilisearchContracts.API.Indexes.Settings.ForeignKeys.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "indexes"
        \.indexUid
        "settings/foreign-keys"
    }
}

extension MeilisearchContracts.API.Indexes.Settings.ForeignKeys.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "indexes"
        \.indexUid
        "settings/foreign-keys"
        HTTP.Body.json([Meilisearch.ForeignKey].self)
    }
}

extension MeilisearchContracts.API.Indexes.Settings.ForeignKeys.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "indexes"
        \.indexUid
        "settings/foreign-keys"
    }
}
