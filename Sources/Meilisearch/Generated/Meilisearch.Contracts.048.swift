public import Byte
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Meilisearch_Types

extension MeilisearchContracts.API.Logs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stream: Stream.Interface, Sendable {
        public protocol Interface {
            func create(_ request: MeilisearchContracts.API.Logs.Stream.Request.Create) async throws(Meilisearch.Failure) -> [Byte]
            func delete() async throws(Meilisearch.Failure)
        }
    }
}

extension MeilisearchContracts.API.Logs.Stream: HTTP.Interface {}

extension MeilisearchContracts.API.Logs.Stream.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "logs/stream"
        HTTP.Body.json(MeilisearchContracts.API.Logs.Stream.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Meilisearch.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Meilisearch.Failure.refusal)
    }
}

extension MeilisearchContracts.API.Logs.Stream.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "logs/stream"
    }
}

extension MeilisearchContracts.API.Logs.Stream {
    public enum Request {}
}

extension MeilisearchContracts.API.Logs.Stream.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var target: String?
        public var mode: MeilisearchContracts.API.Logs.Stream.Request.Create.Mode?
        @Named("profileMemory")
        public var profileMemory: Bool?

        public init(target: String? = nil, mode: MeilisearchContracts.API.Logs.Stream.Request.Create.Mode? = nil, profileMemory: Bool? = nil) {
            self.target = target
            self.mode = mode
            self.profileMemory = profileMemory
        }
    }
}

extension MeilisearchContracts.API.Logs.Stream.Request.Create.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "human": .human
            case "json": .json
            case "profile": .profile
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .human: "human"
        case .json: "json"
        case .profile: "profile"
        case .other(let value): value
        }
    }
}

extension MeilisearchContracts.API.Logs.Stream.Request.Create {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case human
        case json
        case profile
        case other(String)
    }
}
