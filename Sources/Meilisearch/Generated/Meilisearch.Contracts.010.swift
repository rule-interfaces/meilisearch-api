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
    public struct ExperimentalFeatures: ExperimentalFeatures.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Meilisearch.Failure) -> Meilisearch.RuntimeTogglableFeatures
            func update(_ request: MeilisearchContracts.API.ExperimentalFeatures.Request.Update) async throws(Meilisearch.Failure) -> Meilisearch.RuntimeTogglableFeatures
        }
    }
}

extension MeilisearchContracts.API.ExperimentalFeatures: HTTP.Interface {}

extension MeilisearchContracts.API.ExperimentalFeatures.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "experimental-features"
    }
}

extension MeilisearchContracts.API.ExperimentalFeatures.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "experimental-features"
        HTTP.Body.json(MeilisearchContracts.API.ExperimentalFeatures.Request.Update.self)
    }
}

extension MeilisearchContracts.API.ExperimentalFeatures {
    public enum Request {}
}

extension MeilisearchContracts.API.ExperimentalFeatures.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var metrics: Bool?
        @Named("logsRoute")
        public var logsRoute: Bool?
        @Named("tasksStreamingRoute")
        public var tasksStreamingRoute: Bool?
        @Named("editDocumentsByFunction")
        public var editDocumentsByFunction: Bool?
        @Named("containsFilter")
        public var containsFilter: Bool?
        @Named("dynamicSearchRules")
        public var dynamicSearchRules: Bool?
        public var network: Bool?
        @Named("getTaskDocumentsRoute")
        public var getTaskDocumentsRoute: Bool?
        @Named("taskQueueCompactionRoute")
        public var taskQueueCompactionRoute: Bool?
        @Named("compositeEmbedders")
        public var compositeEmbedders: Bool?
        @Named("chatCompletions")
        public var chatCompletions: Bool?
        public var multimodal: Bool?
        @Named("foreignKeys")
        public var foreignKeys: Bool?
        @Named("legacySearch")
        public var legacySearch: Bool?
        @Named("mcpRoute")
        public var mcpRoute: Bool?
        @Named("ignoreEmbedderFailure")
        public var ignoreEmbedderFailure: Bool?

        public init(
            metrics: Bool? = nil,
            logsRoute: Bool? = nil,
            tasksStreamingRoute: Bool? = nil,
            editDocumentsByFunction: Bool? = nil,
            containsFilter: Bool? = nil,
            dynamicSearchRules: Bool? = nil,
            network: Bool? = nil,
            getTaskDocumentsRoute: Bool? = nil,
            taskQueueCompactionRoute: Bool? = nil,
            compositeEmbedders: Bool? = nil,
            chatCompletions: Bool? = nil,
            multimodal: Bool? = nil,
            foreignKeys: Bool? = nil,
            legacySearch: Bool? = nil,
            mcpRoute: Bool? = nil,
            ignoreEmbedderFailure: Bool? = nil
        ) {
            self.metrics = metrics
            self.logsRoute = logsRoute
            self.tasksStreamingRoute = tasksStreamingRoute
            self.editDocumentsByFunction = editDocumentsByFunction
            self.containsFilter = containsFilter
            self.dynamicSearchRules = dynamicSearchRules
            self.network = network
            self.getTaskDocumentsRoute = getTaskDocumentsRoute
            self.taskQueueCompactionRoute = taskQueueCompactionRoute
            self.compositeEmbedders = compositeEmbedders
            self.chatCompletions = chatCompletions
            self.multimodal = multimodal
            self.foreignKeys = foreignKeys
            self.legacySearch = legacySearch
            self.mcpRoute = mcpRoute
            self.ignoreEmbedderFailure = ignoreEmbedderFailure
        }
    }
}
