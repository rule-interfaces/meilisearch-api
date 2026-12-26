public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Meilisearch_Types

extension MeilisearchContracts.API.Indexes.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LocalizedAttributes: LocalizedAttributes.Interface, Sendable {
        public protocol Interface {
            func list(indexUid: String) async throws(Meilisearch.Failure) -> [Meilisearch.LocalizedAttributesRuleView]?
            func replace(indexUid: String, _ request: [Meilisearch.LocalizedAttributesRuleView]) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView
            func delete(indexUid: String) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView
        }
    }
}

extension MeilisearchContracts.API.Indexes.Settings.LocalizedAttributes: HTTP.Interface {}

extension MeilisearchContracts.API.Indexes.Settings.LocalizedAttributes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "indexes"
        \.indexUid
        "settings/localized-attributes"
    }
}

extension MeilisearchContracts.API.Indexes.Settings.LocalizedAttributes.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "indexes"
        \.indexUid
        "settings/localized-attributes"
        HTTP.Body.json([Meilisearch.LocalizedAttributesRuleView].self)
    }
}

extension MeilisearchContracts.API.Indexes.Settings.LocalizedAttributes.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "indexes"
        \.indexUid
        "settings/localized-attributes"
    }
}
