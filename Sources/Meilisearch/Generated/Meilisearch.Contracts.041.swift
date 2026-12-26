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
    public struct WordPosition: WordPosition.Interface, Sendable {
        public protocol Interface {
            func get(indexUid: String) async throws(Meilisearch.Failure) -> Meilisearch.WordPositionSettings
            func update(indexUid: String, _ request: MeilisearchContracts.API.Indexes.Settings.WordPosition.Request.Update) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView
            func delete(indexUid: String) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView
        }
    }
}

extension MeilisearchContracts.API.Indexes.Settings.WordPosition: HTTP.Interface {}

extension MeilisearchContracts.API.Indexes.Settings.WordPosition.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "indexes"
        \.indexUid
        "settings/word-position"
    }
}

extension MeilisearchContracts.API.Indexes.Settings.WordPosition.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "indexes"
        \.indexUid
        "settings/word-position"
        HTTP.Body.json(MeilisearchContracts.API.Indexes.Settings.WordPosition.Request.Update.self)
    }
}

extension MeilisearchContracts.API.Indexes.Settings.WordPosition.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "indexes"
        \.indexUid
        "settings/word-position"
    }
}

extension MeilisearchContracts.API.Indexes.Settings.WordPosition {
    public enum Request {}
}

extension MeilisearchContracts.API.Indexes.Settings.WordPosition.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}
