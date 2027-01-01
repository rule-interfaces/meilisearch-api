public import Async_Sequence
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
public import HTTP_Router_Stream
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Meilisearch_Types

extension MeilisearchContracts.API.Chats.Chat {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Completions: Completions.Interface, Sendable {
        public protocol Interface {
            func create(
                workspaceUid: String,
                _ request: MeilisearchContracts.API.Chats.Chat.Completions.Request.Create
            ) async throws(Meilisearch.Failure) -> Async.Sequence.Witness<Meilisearch.ChatCompletionChunk, Meilisearch.Failure>
        }
    }
}

extension MeilisearchContracts.API.Chats.Chat.Completions: HTTP.Interface {}

extension MeilisearchContracts.API.Chats.Chat.Completions.Create: HTTP.Streaming {
    public typealias Part = Meilisearch.ChatCompletionChunk

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "chats"
        \.workspaceUid
        "chat/completions"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "text/event-stream"))
        HTTP.Body.json(MeilisearchContracts.API.Chats.Chat.Completions.Request.Create.self, marking: "stream", as: true)
    }

    public static var stream: HTTP.Reply.Stream { .init(.events, end: .word("[DONE]")) }
}

extension MeilisearchContracts.API.Chats.Chat.Completions {
    public enum Request {}
}

extension MeilisearchContracts.API.Chats.Chat.Completions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var messages: [Meilisearch.ChatCompletionRequestMessage]
        public var model: String
        public var store: Bool?
        public var reasoningEffort: MeilisearchContracts.API.Chats.Chat.Completions.Request.Create.ReasoningEffort?
        public var metadata: JSON?
        public var frequencyPenalty: Double?
        public var logitBias: JSON?
        public var logprobs: Bool?
        public var topLogprobs: Int64?
        public var maxTokens: Int64?
        public var maxCompletionTokens: Int64?
        public var n: Int64?
        public var modalities: [MeilisearchContracts.API.Chats.Chat.Completions.Request.Create.Modalities]?
        public var prediction: MeilisearchContracts.API.Chats.Chat.Completions.Request.Create.Prediction?
        public var audio: Meilisearch.ChatCompletionAudio?
        public var presencePenalty: Double?
        public var responseFormat: Meilisearch.ResponseFormat?
        public var seed: Int64?
        public var serviceTier: MeilisearchContracts.API.Chats.Chat.Completions.Request.Create.ServiceTier?
        public var stop: Meilisearch.Stop?
        public var streamOptions: Meilisearch.ChatCompletionStreamOptions?
        public var temperature: Double?
        public var topP: Double?
        public var tools: [Meilisearch.ChatCompletionTool]?
        public var toolChoice: Meilisearch.ChatCompletionToolChoiceOption?
        public var parallelToolCalls: Bool?
        public var user: String?
        public var functionCall: Meilisearch.ChatCompletionFunctionCall?
        public var functions: [Meilisearch.ChatCompletionFunctions]?

        public init(
            messages: [Meilisearch.ChatCompletionRequestMessage],
            model: String,
            store: Bool? = nil,
            reasoningEffort: MeilisearchContracts.API.Chats.Chat.Completions.Request.Create.ReasoningEffort? = nil,
            metadata: JSON? = nil,
            frequencyPenalty: Double? = nil,
            logitBias: JSON? = nil,
            logprobs: Bool? = nil,
            topLogprobs: Int64? = nil,
            maxTokens: Int64? = nil,
            maxCompletionTokens: Int64? = nil,
            n: Int64? = nil,
            modalities: [MeilisearchContracts.API.Chats.Chat.Completions.Request.Create.Modalities]? = nil,
            prediction: MeilisearchContracts.API.Chats.Chat.Completions.Request.Create.Prediction? = nil,
            audio: Meilisearch.ChatCompletionAudio? = nil,
            presencePenalty: Double? = nil,
            responseFormat: Meilisearch.ResponseFormat? = nil,
            seed: Int64? = nil,
            serviceTier: MeilisearchContracts.API.Chats.Chat.Completions.Request.Create.ServiceTier? = nil,
            stop: Meilisearch.Stop? = nil,
            streamOptions: Meilisearch.ChatCompletionStreamOptions? = nil,
            temperature: Double? = nil,
            topP: Double? = nil,
            tools: [Meilisearch.ChatCompletionTool]? = nil,
            toolChoice: Meilisearch.ChatCompletionToolChoiceOption? = nil,
            parallelToolCalls: Bool? = nil,
            user: String? = nil,
            functionCall: Meilisearch.ChatCompletionFunctionCall? = nil,
            functions: [Meilisearch.ChatCompletionFunctions]? = nil
        ) {
            self.messages = messages
            self.model = model
            self.store = store
            self.reasoningEffort = reasoningEffort
            self.metadata = metadata
            self.frequencyPenalty = frequencyPenalty
            self.logitBias = logitBias
            self.logprobs = logprobs
            self.topLogprobs = topLogprobs
            self.maxTokens = maxTokens
            self.maxCompletionTokens = maxCompletionTokens
            self.n = n
            self.modalities = modalities
            self.prediction = prediction
            self.audio = audio
            self.presencePenalty = presencePenalty
            self.responseFormat = responseFormat
            self.seed = seed
            self.serviceTier = serviceTier
            self.stop = stop
            self.streamOptions = streamOptions
            self.temperature = temperature
            self.topP = topP
            self.tools = tools
            self.toolChoice = toolChoice
            self.parallelToolCalls = parallelToolCalls
            self.user = user
            self.functionCall = functionCall
            self.functions = functions
        }
    }
}

extension MeilisearchContracts.API.Chats.Chat.Completions.Request.Create.ReasoningEffort {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension MeilisearchContracts.API.Chats.Chat.Completions.Request.Create.Modalities {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "audio": .audio
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .audio: "audio"
        case .other(let value): value
        }
    }
}

extension MeilisearchContracts.API.Chats.Chat.Completions.Request.Create.Prediction.TypeValue {
    public var description: String { rawValue }
}

extension MeilisearchContracts.API.Chats.Chat.Completions.Request.Create.Prediction {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case content
    }
}

extension MeilisearchContracts.API.Chats.Chat.Completions.Request.Create.ServiceTier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "default": .`default`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .`default`: "default"
        case .other(let value): value
        }
    }
}

extension MeilisearchContracts.API.Chats.Chat.Completions.Request.Create {
    public enum ReasoningEffort: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(String)
    }
}

extension MeilisearchContracts.API.Chats.Chat.Completions.Request.Create {
    public enum Modalities: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case audio
        case other(String)
    }
}

extension MeilisearchContracts.API.Chats.Chat.Completions.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Prediction: Hashable, Sendable, JSON.Coded {
        public var content: Meilisearch.PredictionContentContent
        public let type: MeilisearchContracts.API.Chats.Chat.Completions.Request.Create.Prediction.TypeValue

        public init(content: Meilisearch.PredictionContentContent) {
            self.content = content
            self.type = .content
        }

        private init(content: Meilisearch.PredictionContentContent, type: MeilisearchContracts.API.Chats.Chat.Completions.Request.Create.Prediction.TypeValue) {
            self.content = content
            self.type = type
        }
    }
}

extension MeilisearchContracts.API.Chats.Chat.Completions.Request.Create {
    public enum ServiceTier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case `default`
        case other(String)
    }
}
