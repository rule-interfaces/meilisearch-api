public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Meilisearch_Types

extension MeilisearchContracts.API.Indexes.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PrefixSearch: PrefixSearch.Interface, Sendable {
        public protocol Interface {
            func get(indexUid: String) async throws(Meilisearch.Failure) -> MeilisearchContracts.API.Indexes.Settings.PrefixSearch.Reply.Get
            func replace(indexUid: String, _ request: MeilisearchContracts.API.Indexes.Settings.PrefixSearch.Request.ReplaceBody) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView
            func delete(indexUid: String) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView
        }
    }
}

extension MeilisearchContracts.API.Indexes.Settings.PrefixSearch: HTTP.Interface {}

extension MeilisearchContracts.API.Indexes.Settings.PrefixSearch.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "indexes"
        \.indexUid
        "settings/prefix-search"
    }
}

extension MeilisearchContracts.API.Indexes.Settings.PrefixSearch.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "indexes"
        \.indexUid
        "settings/prefix-search"
        HTTP.Body.json(MeilisearchContracts.API.Indexes.Settings.PrefixSearch.Request.ReplaceBody.self)
    }
}

extension MeilisearchContracts.API.Indexes.Settings.PrefixSearch.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "indexes"
        \.indexUid
        "settings/prefix-search"
    }
}

extension MeilisearchContracts.API.Indexes.Settings.PrefixSearch {
    public enum Request {}
}

extension MeilisearchContracts.API.Indexes.Settings.PrefixSearch.Request {
    public enum ReplaceBody: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case indexingTime
        case disabled
        case other(String)
    }
}

extension MeilisearchContracts.API.Indexes.Settings.PrefixSearch {
    public enum Reply {}
}

extension MeilisearchContracts.API.Indexes.Settings.PrefixSearch.Reply {
    public enum Get: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case indexingTime
        case disabled
        case other(String)
    }
}

extension MeilisearchContracts.API.Indexes.Settings.PrefixSearch.Reply.Get {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "indexingTime": .indexingTime
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .indexingTime: "indexingTime"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension MeilisearchContracts.API.Indexes.Settings.PrefixSearch.Request.ReplaceBody {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "indexingTime": .indexingTime
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .indexingTime: "indexingTime"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}
