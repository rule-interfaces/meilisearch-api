public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Meilisearch_Types

extension MeilisearchContracts.API.Indexes.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ProximityPrecision: ProximityPrecision.Interface, Sendable {
        public protocol Interface {
            func get(indexUid: String) async throws(Meilisearch.Failure) -> MeilisearchContracts.API.Indexes.Settings.ProximityPrecision.Reply.Get
            func replace(
                indexUid: String,
                _ request: MeilisearchContracts.API.Indexes.Settings.ProximityPrecision.Request.ReplaceBody
            ) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView
            func delete(indexUid: String) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView
        }
    }
}

extension MeilisearchContracts.API.Indexes.Settings.ProximityPrecision: HTTP.Interface {}

extension MeilisearchContracts.API.Indexes.Settings.ProximityPrecision.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "indexes"
        \.indexUid
        "settings/proximity-precision"
    }
}

extension MeilisearchContracts.API.Indexes.Settings.ProximityPrecision.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "indexes"
        \.indexUid
        "settings/proximity-precision"
        HTTP.Body.json(MeilisearchContracts.API.Indexes.Settings.ProximityPrecision.Request.ReplaceBody.self)
    }
}

extension MeilisearchContracts.API.Indexes.Settings.ProximityPrecision.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "indexes"
        \.indexUid
        "settings/proximity-precision"
    }
}

extension MeilisearchContracts.API.Indexes.Settings.ProximityPrecision {
    public enum Request {}
}

extension MeilisearchContracts.API.Indexes.Settings.ProximityPrecision.Request {
    public enum ReplaceBody: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case byWord
        case byAttribute
        case other(String)
    }
}

extension MeilisearchContracts.API.Indexes.Settings.ProximityPrecision {
    public enum Reply {}
}

extension MeilisearchContracts.API.Indexes.Settings.ProximityPrecision.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case byWord
        case byAttribute
        case other(String)
    }
}

extension MeilisearchContracts.API.Indexes.Settings.ProximityPrecision.Reply.Get {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "byWord": .byWord
            case "byAttribute": .byAttribute
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .byWord: "byWord"
        case .byAttribute: "byAttribute"
        case .other(let value): value
        }
    }
}

extension MeilisearchContracts.API.Indexes.Settings.ProximityPrecision.Request.ReplaceBody {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "byWord": .byWord
            case "byAttribute": .byAttribute
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .byWord: "byWord"
        case .byAttribute: "byAttribute"
        case .other(let value): value
        }
    }
}
