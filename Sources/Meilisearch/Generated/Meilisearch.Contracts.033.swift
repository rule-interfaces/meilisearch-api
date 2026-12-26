public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Meilisearch_Types

extension MeilisearchContracts.API.Indexes.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RankingRules: RankingRules.Interface, Sendable {
        public protocol Interface {
            func list(indexUid: String) async throws(Meilisearch.Failure) -> [Meilisearch.RankingRuleView]
            func replace(indexUid: String, _ request: [Meilisearch.RankingRuleView]) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView
            func delete(indexUid: String) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView
        }
    }
}

extension MeilisearchContracts.API.Indexes.Settings.RankingRules: HTTP.Interface {}

extension MeilisearchContracts.API.Indexes.Settings.RankingRules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "indexes"
        \.indexUid
        "settings/ranking-rules"
    }
}

extension MeilisearchContracts.API.Indexes.Settings.RankingRules.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "indexes"
        \.indexUid
        "settings/ranking-rules"
        HTTP.Body.json([Meilisearch.RankingRuleView].self)
    }
}

extension MeilisearchContracts.API.Indexes.Settings.RankingRules.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "indexes"
        \.indexUid
        "settings/ranking-rules"
    }
}
