public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Meilisearch_Types

extension MeilisearchContracts.API.Indexes.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FilterableAttributes: FilterableAttributes.Interface, Sendable {
        public protocol Interface {
            func list(indexUid: String) async throws(Meilisearch.Failure) -> [Meilisearch.FilterableAttributesRule]
            func replace(indexUid: String, _ request: [Meilisearch.FilterableAttributesRule]) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView
            func delete(indexUid: String) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView
        }
    }
}

extension MeilisearchContracts.API.Indexes.Settings.FilterableAttributes: HTTP.Interface {}

extension MeilisearchContracts.API.Indexes.Settings.FilterableAttributes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "indexes"
        \.indexUid
        "settings/filterable-attributes"
    }
}

extension MeilisearchContracts.API.Indexes.Settings.FilterableAttributes.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "indexes"
        \.indexUid
        "settings/filterable-attributes"
        HTTP.Body.json([Meilisearch.FilterableAttributesRule].self)
    }
}

extension MeilisearchContracts.API.Indexes.Settings.FilterableAttributes.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "indexes"
        \.indexUid
        "settings/filterable-attributes"
    }
}
