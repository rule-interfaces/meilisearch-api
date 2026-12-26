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
    public struct Faceting: Faceting.Interface, Sendable {
        public protocol Interface {
            func get(indexUid: String) async throws(Meilisearch.Failure) -> Meilisearch.FacetingSettings
            func update(indexUid: String, _ request: MeilisearchContracts.API.Indexes.Settings.Faceting.Request.Update) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView
            func delete(indexUid: String) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView
        }
    }
}

extension MeilisearchContracts.API.Indexes.Settings.Faceting: HTTP.Interface {}

extension MeilisearchContracts.API.Indexes.Settings.Faceting.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "indexes"
        \.indexUid
        "settings/faceting"
    }
}

extension MeilisearchContracts.API.Indexes.Settings.Faceting.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "indexes"
        \.indexUid
        "settings/faceting"
        HTTP.Body.json(MeilisearchContracts.API.Indexes.Settings.Faceting.Request.Update.self)
    }
}

extension MeilisearchContracts.API.Indexes.Settings.Faceting.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "indexes"
        \.indexUid
        "settings/faceting"
    }
}

extension MeilisearchContracts.API.Indexes.Settings.Faceting {
    public enum Request {}
}

extension MeilisearchContracts.API.Indexes.Settings.Faceting.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("maxValuesPerFacet")
        public var maxValuesPerFacet: Int64?
        @Named("sortFacetValuesBy")
        public var sortFacetValuesBy: [String: MeilisearchContracts.API.Indexes.Settings.Faceting.Request.Update.SortFacetValuesBy]?

        public init(maxValuesPerFacet: Int64? = nil, sortFacetValuesBy: [String: MeilisearchContracts.API.Indexes.Settings.Faceting.Request.Update.SortFacetValuesBy]? = nil) {
            self.maxValuesPerFacet = maxValuesPerFacet
            self.sortFacetValuesBy = sortFacetValuesBy
        }
    }
}

extension MeilisearchContracts.API.Indexes.Settings.Faceting.Request.Update.SortFacetValuesBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "alpha": .alpha
            case "count": .count
            case "sampledCount": .sampledCount
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .alpha: "alpha"
        case .count: "count"
        case .sampledCount: "sampledCount"
        case .other(let value): value
        }
    }
}

extension MeilisearchContracts.API.Indexes.Settings.Faceting.Request.Update {
    public enum SortFacetValuesBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case alpha
        case count
        case sampledCount
        case other(String)
    }
}
