import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Meilisearch_Types

extension MeilisearchContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DynamicSearchRules: DynamicSearchRules.Interface, Sendable {
        public protocol Interface {
            var target: MeilisearchContracts.API.DynamicSearchRules.Target { get }
            func list(_ request: MeilisearchContracts.API.DynamicSearchRules.Request.List) async throws(Meilisearch.Failure) -> Meilisearch.DynamicSearchRules
            func clear() async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView
            func get(uid: String) async throws(Meilisearch.Failure) -> Meilisearch.DynamicSearchRule
            func update(uid: String, _ request: MeilisearchContracts.API.DynamicSearchRules.Request.Update) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView
            func delete(uid: String) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView
        }
    }
}

extension MeilisearchContracts.API.DynamicSearchRules: HTTP.Interface {}

extension MeilisearchContracts.API.DynamicSearchRules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "dynamic-search-rules"
        HTTP.Body.json(MeilisearchContracts.API.DynamicSearchRules.Request.List.self)
    }
}

extension MeilisearchContracts.API.DynamicSearchRules.Clear: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "dynamic-search-rules"
    }
}

extension MeilisearchContracts.API.DynamicSearchRules.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "dynamic-search-rules"
        \.uid
    }
}

extension MeilisearchContracts.API.DynamicSearchRules.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "dynamic-search-rules"
        \.uid
        HTTP.Body.json(MeilisearchContracts.API.DynamicSearchRules.Request.Update.self)
    }
}

extension MeilisearchContracts.API.DynamicSearchRules.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "dynamic-search-rules"
        \.uid
    }
}

extension MeilisearchContracts.API.DynamicSearchRules {
    public enum Request {}
}

extension MeilisearchContracts.API.DynamicSearchRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var offset: Int64?
        public var limit: Int64?
        public var filter: Meilisearch.ListRulesFilter?
        @Named("showTarget")
        public var showTarget: Bool?

        public init(offset: Int64? = nil, limit: Int64? = nil, filter: Meilisearch.ListRulesFilter? = nil, showTarget: Bool? = nil) {
            self.offset = offset
            self.limit = limit
            self.filter = filter
            self.showTarget = showTarget
        }
    }
}

extension MeilisearchContracts.API.DynamicSearchRules.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var precedence: Int64?
        public var active: Bool?
        public var conditions: Meilisearch.Conditions?
        public var actions: Meilisearch.RuleActions?

        public init(description: String? = nil, precedence: Int64? = nil, active: Bool? = nil, conditions: Meilisearch.Conditions? = nil, actions: Meilisearch.RuleActions? = nil) {
            self.description = description
            self.precedence = precedence
            self.active = active
            self.conditions = conditions
            self.actions = actions
        }
    }
}
