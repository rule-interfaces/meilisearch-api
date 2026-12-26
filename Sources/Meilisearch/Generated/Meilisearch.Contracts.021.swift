public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Meilisearch_Types

extension MeilisearchContracts.API.Indexes.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DisplayedAttributes: DisplayedAttributes.Interface, Sendable {
        public protocol Interface {
            func list(indexUid: String) async throws(Meilisearch.Failure) -> [String]
            func replace(indexUid: String, _ request: [String]) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView
            func delete(indexUid: String) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView
        }
    }
}

extension MeilisearchContracts.API.Indexes.Settings.DisplayedAttributes: HTTP.Interface {}

extension MeilisearchContracts.API.Indexes.Settings.DisplayedAttributes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "indexes"
        \.indexUid
        "settings/displayed-attributes"
    }
}

extension MeilisearchContracts.API.Indexes.Settings.DisplayedAttributes.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "indexes"
        \.indexUid
        "settings/displayed-attributes"
        HTTP.Body.json([String].self)
    }
}

extension MeilisearchContracts.API.Indexes.Settings.DisplayedAttributes.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "indexes"
        \.indexUid
        "settings/displayed-attributes"
    }
}
