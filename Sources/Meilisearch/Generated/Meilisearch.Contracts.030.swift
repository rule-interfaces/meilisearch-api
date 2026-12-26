import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Meilisearch_Types

extension MeilisearchContracts.API.Indexes.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pagination: Pagination.Interface, Sendable {
        public protocol Interface {
            func get(indexUid: String) async throws(Meilisearch.Failure) -> Meilisearch.PaginationSettings
            func update(indexUid: String, _ request: MeilisearchContracts.API.Indexes.Settings.Pagination.Request.Update) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView
            func delete(indexUid: String) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView
        }
    }
}

extension MeilisearchContracts.API.Indexes.Settings.Pagination: HTTP.Interface {}

extension MeilisearchContracts.API.Indexes.Settings.Pagination.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "indexes"
        \.indexUid
        "settings/pagination"
    }
}

extension MeilisearchContracts.API.Indexes.Settings.Pagination.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "indexes"
        \.indexUid
        "settings/pagination"
        HTTP.Body.json(MeilisearchContracts.API.Indexes.Settings.Pagination.Request.Update.self)
    }
}

extension MeilisearchContracts.API.Indexes.Settings.Pagination.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "indexes"
        \.indexUid
        "settings/pagination"
    }
}

extension MeilisearchContracts.API.Indexes.Settings.Pagination {
    public enum Request {}
}

extension MeilisearchContracts.API.Indexes.Settings.Pagination.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("maxTotalHits")
        public var maxTotalHits: Int64?

        public init(maxTotalHits: Int64? = nil) {
            self.maxTotalHits = maxTotalHits
        }
    }
}
