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
    public struct Embedders: Embedders.Interface, Sendable {
        public protocol Interface {
            func get(indexUid: String) async throws(Meilisearch.Failure) -> [String: MeilisearchContracts.API.Indexes.Settings.Embedders.Reply.Get?]
            func update(
                indexUid: String,
                _ request: [String: MeilisearchContracts.API.Indexes.Settings.Embedders.Request.UpdateBody?]
            ) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView
            func delete(indexUid: String) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView
        }
    }
}

extension MeilisearchContracts.API.Indexes.Settings.Embedders: HTTP.Interface {}

extension MeilisearchContracts.API.Indexes.Settings.Embedders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "indexes"
        \.indexUid
        "settings/embedders"
    }
}

extension MeilisearchContracts.API.Indexes.Settings.Embedders.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "indexes"
        \.indexUid
        "settings/embedders"
        HTTP.Body.json([String: MeilisearchContracts.API.Indexes.Settings.Embedders.Request.UpdateBody?].self)
    }
}

extension MeilisearchContracts.API.Indexes.Settings.Embedders.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "indexes"
        \.indexUid
        "settings/embedders"
    }
}

extension MeilisearchContracts.API.Indexes.Settings.Embedders {
    public enum Request {}
}

extension MeilisearchContracts.API.Indexes.Settings.Embedders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateBody: Hashable, Sendable, JSON.Coded {
        public var source: MeilisearchContracts.API.Indexes.Settings.Embedders.Request.UpdateBody.Source?
        public var model: String?
        public var revision: String?
        public var pooling: MeilisearchContracts.API.Indexes.Settings.Embedders.Request.UpdateBody.Pooling?
        @Named("apiKey")
        public var apiKey: String?
        public var dimensions: Int64?
        @Named("binaryQuantized")
        public var binaryQuantized: Bool?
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
        @Named("searchEmbedder")
        public var searchEmbedder: Meilisearch.SubEmbeddingSettings?
        @Named("indexingEmbedder")
        public var indexingEmbedder: Meilisearch.SubEmbeddingSettings?
        public var distribution: Meilisearch.DistributionShift?

        @inline(never)
        public init(
            source: MeilisearchContracts.API.Indexes.Settings.Embedders.Request.UpdateBody.Source? = nil,
            model: String? = nil,
            revision: String? = nil,
            pooling: MeilisearchContracts.API.Indexes.Settings.Embedders.Request.UpdateBody.Pooling? = nil,
            apiKey: String? = nil,
            dimensions: Int64? = nil,
            binaryQuantized: Bool? = nil,
            documentTemplate: String? = nil,
            documentTemplateMaxBytes: Int64? = nil,
            url: String? = nil,
            indexingFragments: JSON? = nil,
            searchFragments: JSON? = nil,
            request: JSON? = nil,
            response: JSON? = nil,
            headers: [String: String]? = nil,
            searchEmbedder: Meilisearch.SubEmbeddingSettings? = nil,
            indexingEmbedder: Meilisearch.SubEmbeddingSettings? = nil,
            distribution: Meilisearch.DistributionShift? = nil
        ) {
            self.source = source
            self.model = model
            self.revision = revision
            self.pooling = pooling
            self.apiKey = apiKey
            self.dimensions = dimensions
            self.binaryQuantized = binaryQuantized
            self.documentTemplate = documentTemplate
            self.documentTemplateMaxBytes = documentTemplateMaxBytes
            self.url = url
            self.indexingFragments = indexingFragments
            self.searchFragments = searchFragments
            self.request = request
            self.response = response
            self.headers = headers
            self.searchEmbedder = searchEmbedder
            self.indexingEmbedder = indexingEmbedder
            self.distribution = distribution
        }
    }
}

extension MeilisearchContracts.API.Indexes.Settings.Embedders {
    public enum Reply {}
}

extension MeilisearchContracts.API.Indexes.Settings.Embedders.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var source: MeilisearchContracts.API.Indexes.Settings.Embedders.Reply.Get.Source?
        public var model: String?
        public var revision: String?
        public var pooling: MeilisearchContracts.API.Indexes.Settings.Embedders.Reply.Get.Pooling?
        @Named("apiKey")
        public var apiKey: String?
        public var dimensions: Int64?
        @Named("binaryQuantized")
        public var binaryQuantized: Bool?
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
        @Named("searchEmbedder")
        public var searchEmbedder: Meilisearch.SubEmbeddingSettings?
        @Named("indexingEmbedder")
        public var indexingEmbedder: Meilisearch.SubEmbeddingSettings?
        public var distribution: Meilisearch.DistributionShift?

        @inline(never)
        public init(
            source: MeilisearchContracts.API.Indexes.Settings.Embedders.Reply.Get.Source? = nil,
            model: String? = nil,
            revision: String? = nil,
            pooling: MeilisearchContracts.API.Indexes.Settings.Embedders.Reply.Get.Pooling? = nil,
            apiKey: String? = nil,
            dimensions: Int64? = nil,
            binaryQuantized: Bool? = nil,
            documentTemplate: String? = nil,
            documentTemplateMaxBytes: Int64? = nil,
            url: String? = nil,
            indexingFragments: JSON? = nil,
            searchFragments: JSON? = nil,
            request: JSON? = nil,
            response: JSON? = nil,
            headers: [String: String]? = nil,
            searchEmbedder: Meilisearch.SubEmbeddingSettings? = nil,
            indexingEmbedder: Meilisearch.SubEmbeddingSettings? = nil,
            distribution: Meilisearch.DistributionShift? = nil
        ) {
            self.source = source
            self.model = model
            self.revision = revision
            self.pooling = pooling
            self.apiKey = apiKey
            self.dimensions = dimensions
            self.binaryQuantized = binaryQuantized
            self.documentTemplate = documentTemplate
            self.documentTemplateMaxBytes = documentTemplateMaxBytes
            self.url = url
            self.indexingFragments = indexingFragments
            self.searchFragments = searchFragments
            self.request = request
            self.response = response
            self.headers = headers
            self.searchEmbedder = searchEmbedder
            self.indexingEmbedder = indexingEmbedder
            self.distribution = distribution
        }
    }
}

extension MeilisearchContracts.API.Indexes.Settings.Embedders.Reply.Get.Source {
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

extension MeilisearchContracts.API.Indexes.Settings.Embedders.Reply.Get.Pooling {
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

extension MeilisearchContracts.API.Indexes.Settings.Embedders.Reply.Get {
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

extension MeilisearchContracts.API.Indexes.Settings.Embedders.Reply.Get {
    public enum Pooling: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case useModel
        case forceCls
        case forceMean
        case other(String)
    }
}

extension MeilisearchContracts.API.Indexes.Settings.Embedders.Request.UpdateBody.Source {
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

extension MeilisearchContracts.API.Indexes.Settings.Embedders.Request.UpdateBody.Pooling {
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

extension MeilisearchContracts.API.Indexes.Settings.Embedders.Request.UpdateBody {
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

extension MeilisearchContracts.API.Indexes.Settings.Embedders.Request.UpdateBody {
    public enum Pooling: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case useModel
        case forceCls
        case forceMean
        case other(String)
    }
}
