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
    public struct Chat: Chat.Interface, Sendable {
        public protocol Interface {
            func get(indexUid: String) async throws(Meilisearch.Failure) -> Meilisearch.ChatSettings
            func update(indexUid: String, _ request: MeilisearchContracts.API.Indexes.Settings.Chat.Request.Update) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView
            func delete(indexUid: String) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView
        }
    }
}

extension MeilisearchContracts.API.Indexes.Settings.Chat: HTTP.Interface {}

extension MeilisearchContracts.API.Indexes.Settings.Chat.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "indexes"
        \.indexUid
        "settings/chat"
    }
}

extension MeilisearchContracts.API.Indexes.Settings.Chat.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "indexes"
        \.indexUid
        "settings/chat"
        HTTP.Body.json(MeilisearchContracts.API.Indexes.Settings.Chat.Request.Update.self)
    }
}

extension MeilisearchContracts.API.Indexes.Settings.Chat.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "indexes"
        \.indexUid
        "settings/chat"
    }
}

extension MeilisearchContracts.API.Indexes.Settings.Chat {
    public enum Request {}
}

extension MeilisearchContracts.API.Indexes.Settings.Chat.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        @Named("documentTemplate")
        public var documentTemplate: String?
        @Named("documentTemplateMaxBytes")
        public var documentTemplateMaxBytes: Int64?
        @Named("searchParameters")
        public var searchParameters: Meilisearch.ChatSearchParams?

        public init(description: String? = nil, documentTemplate: String? = nil, documentTemplateMaxBytes: Int64? = nil, searchParameters: Meilisearch.ChatSearchParams? = nil) {
            self.description = description
            self.documentTemplate = documentTemplate
            self.documentTemplateMaxBytes = documentTemplateMaxBytes
            self.searchParameters = searchParameters
        }
    }
}
