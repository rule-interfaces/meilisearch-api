import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Meilisearch_Types

extension MeilisearchContracts.API.Chats {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func get(workspaceUid: String) async throws(Meilisearch.Failure) -> Meilisearch.ChatWorkspaceSettings
            func update(workspaceUid: String, _ request: MeilisearchContracts.API.Chats.Settings.Request.Update) async throws(Meilisearch.Failure) -> Meilisearch.ChatWorkspaceSettings
            func delete(workspaceUid: String) async throws(Meilisearch.Failure) -> Meilisearch.ChatWorkspaceSettings
        }
    }
}

extension MeilisearchContracts.API.Chats.Settings: HTTP.Interface {}

extension MeilisearchContracts.API.Chats.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "chats"
        \.workspaceUid
        "settings"
    }
}

extension MeilisearchContracts.API.Chats.Settings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "chats"
        \.workspaceUid
        "settings"
        HTTP.Body.json(MeilisearchContracts.API.Chats.Settings.Request.Update.self)
    }
}

extension MeilisearchContracts.API.Chats.Settings.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "chats"
        \.workspaceUid
        "settings"
    }
}

extension MeilisearchContracts.API.Chats.Settings {
    public enum Request {}
}

extension MeilisearchContracts.API.Chats.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var source: MeilisearchContracts.API.Chats.Settings.Request.Update.Source?
        @Named("orgId")
        public var orgId: String?
        @Named("projectId")
        public var projectId: String?
        @Named("apiVersion")
        public var apiVersion: String?
        @Named("deploymentId")
        public var deploymentId: String?
        @Named("baseUrl")
        public var baseUrl: String?
        @Named("apiKey")
        public var apiKey: String?
        public var prompts: MeilisearchContracts.API.Chats.Settings.Request.Update.Prompts?

        public init(
            source: MeilisearchContracts.API.Chats.Settings.Request.Update.Source? = nil,
            orgId: String? = nil,
            projectId: String? = nil,
            apiVersion: String? = nil,
            deploymentId: String? = nil,
            baseUrl: String? = nil,
            apiKey: String? = nil,
            prompts: MeilisearchContracts.API.Chats.Settings.Request.Update.Prompts? = nil
        ) {
            self.source = source
            self.orgId = orgId
            self.projectId = projectId
            self.apiVersion = apiVersion
            self.deploymentId = deploymentId
            self.baseUrl = baseUrl
            self.apiKey = apiKey
            self.prompts = prompts
        }
    }
}

extension MeilisearchContracts.API.Chats.Settings.Request.Update.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "openAi": .openAi
            case "mistral": .mistral
            case "azureOpenAi": .azureOpenAi
            case "vLlm": .vLlm
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .openAi: "openAi"
        case .mistral: "mistral"
        case .azureOpenAi: "azureOpenAi"
        case .vLlm: "vLlm"
        case .other(let value): value
        }
    }
}

extension MeilisearchContracts.API.Chats.Settings.Request.Update {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case openAi
        case mistral
        case azureOpenAi
        case vLlm
        case other(String)
    }
}

extension MeilisearchContracts.API.Chats.Settings.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Prompts: Hashable, Sendable, JSON.Coded {
        public var system: String?
        @Named("searchDescription")
        public var searchDescription: String?
        @Named("searchQParam")
        public var searchQParam: String?
        @Named("searchFilterParam")
        public var searchFilterParam: String?
        @Named("searchIndexUidParam")
        public var searchIndexUidParam: String?

        public init(system: String? = nil, searchDescription: String? = nil, searchQParam: String? = nil, searchFilterParam: String? = nil, searchIndexUidParam: String? = nil) {
            self.system = system
            self.searchDescription = searchDescription
            self.searchQParam = searchQParam
            self.searchFilterParam = searchFilterParam
            self.searchIndexUidParam = searchIndexUidParam
        }
    }
}
