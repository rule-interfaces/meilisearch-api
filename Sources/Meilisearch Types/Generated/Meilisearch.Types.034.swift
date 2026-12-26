import Coder_Macros
public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubEmbeddingSettings: Hashable, Sendable, JSON.Coded {
        public var source: Meilisearch.SubEmbeddingSettings.Source?
        public var model: String?
        public var revision: String?
        public var pooling: Meilisearch.SubEmbeddingSettings.Pooling?
        @Named("apiKey")
        public var apiKey: String?
        public var dimensions: Int64?
        @Named("documentTemplate")
        public var documentTemplate: String?
        @Named("documentTemplateMaxBytes")
        public var documentTemplateMaxBytes: Int64?
        public var url: String?
        @Named("indexingFragments")
        public var indexingFragments: JSON?
        @Named("searchFragments")
        public var searchFragments: JSON?
        public var request: JSON?
        public var response: JSON?
        public var headers: [String: String]?

        public init(
            source: Meilisearch.SubEmbeddingSettings.Source? = nil,
            model: String? = nil,
            revision: String? = nil,
            pooling: Meilisearch.SubEmbeddingSettings.Pooling? = nil,
            apiKey: String? = nil,
            dimensions: Int64? = nil,
            documentTemplate: String? = nil,
            documentTemplateMaxBytes: Int64? = nil,
            url: String? = nil,
            indexingFragments: JSON? = nil,
            searchFragments: JSON? = nil,
            request: JSON? = nil,
            response: JSON? = nil,
            headers: [String: String]? = nil
        ) {
            self.source = source
            self.model = model
            self.revision = revision
            self.pooling = pooling
            self.apiKey = apiKey
            self.dimensions = dimensions
            self.documentTemplate = documentTemplate
            self.documentTemplateMaxBytes = documentTemplateMaxBytes
            self.url = url
            self.indexingFragments = indexingFragments
            self.searchFragments = searchFragments
            self.request = request
            self.response = response
            self.headers = headers
        }
    }
}

extension Meilisearch.SubEmbeddingSettings.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "openAi": .openAi
            case "huggingFace": .huggingFace
            case "ollama": .ollama
            case "userProvided": .userProvided
            case "rest": .rest
            case "composite": .composite
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .openAi: "openAi"
        case .huggingFace: "huggingFace"
        case .ollama: "ollama"
        case .userProvided: "userProvided"
        case .rest: "rest"
        case .composite: "composite"
        case .other(let value): value
        }
    }
}

extension Meilisearch.SubEmbeddingSettings.Pooling {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "useModel": .useModel
            case "forceCls": .forceCls
            case "forceMean": .forceMean
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .useModel: "useModel"
        case .forceCls: "forceCls"
        case .forceMean: "forceMean"
        case .other(let value): value
        }
    }
}

extension Meilisearch.SubEmbeddingSettings {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case openAi
        case huggingFace
        case ollama
        case userProvided
        case rest
        case composite
        case other(String)
    }
}

extension Meilisearch.SubEmbeddingSettings {
    public enum Pooling: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case useModel
        case forceCls
        case forceMean
        case other(String)
    }
}
