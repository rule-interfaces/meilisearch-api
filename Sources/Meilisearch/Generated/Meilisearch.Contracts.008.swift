public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Meilisearch_Types

extension MeilisearchContracts.API.DynamicSearchRules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Target: Target.Interface, Sendable {
        public protocol Interface {
            func get(uid: String) async throws(Meilisearch.Failure) -> Meilisearch.DynamicSearchRuleTarget
        }
    }
}

extension MeilisearchContracts.API.DynamicSearchRules.Target: HTTP.Interface {}

extension MeilisearchContracts.API.DynamicSearchRules.Target.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "dynamic-search-rules"
        \.uid
        "target"
    }
}
