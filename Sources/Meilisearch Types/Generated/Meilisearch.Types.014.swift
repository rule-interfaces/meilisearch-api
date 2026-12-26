import Coder_Macros
public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatWorkspaceSettings: Hashable, Sendable, JSON.Coded {
        public var source: Meilisearch.ChatWorkspaceSettings.Source?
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
        public var prompts: Meilisearch.ChatWorkspaceSettings.Prompts?

        public init(
            source: Meilisearch.ChatWorkspaceSettings.Source? = nil,
            orgId: String? = nil,
            projectId: String? = nil,
            apiVersion: String? = nil,
            deploymentId: String? = nil,
            baseUrl: String? = nil,
            apiKey: String? = nil,
            prompts: Meilisearch.ChatWorkspaceSettings.Prompts? = nil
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

extension Meilisearch.ChatWorkspaceSettings.Source {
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

extension Meilisearch.ChatWorkspaceSettings {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case openAi
        case mistral
        case azureOpenAi
        case vLlm
        case other(String)
    }
}

extension Meilisearch.ChatWorkspaceSettings {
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
