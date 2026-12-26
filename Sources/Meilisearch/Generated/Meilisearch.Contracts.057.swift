import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Meilisearch_Types

extension MeilisearchContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            func get(_ query: MeilisearchContracts.API.Stats.Request.GetQuery) async throws(Meilisearch.Failure) -> Meilisearch.Stats
        }
    }
}

extension MeilisearchContracts.API.Stats: HTTP.Interface {}

extension MeilisearchContracts.API.Stats.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "stats"
        HTTP.Query.form(MeilisearchContracts.API.Stats.Request.GetQuery.self)
    }
}

extension MeilisearchContracts.API.Stats {
    public enum Request {}
}

extension MeilisearchContracts.API.Stats.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("showInternalDatabaseSizes")
        public var showInternalDatabaseSizes: Bool?
        @Named("sizeFormat")
        public var sizeFormat: MeilisearchContracts.API.Stats.Request.GetQuery.SizeFormat?

        public init(showInternalDatabaseSizes: Bool? = nil, sizeFormat: MeilisearchContracts.API.Stats.Request.GetQuery.SizeFormat? = nil) {
            self.showInternalDatabaseSizes = showInternalDatabaseSizes
            self.sizeFormat = sizeFormat
        }
    }
}

extension MeilisearchContracts.API.Stats.Request.GetQuery.SizeFormat {
    public var description: String { rawValue }
}

extension MeilisearchContracts.API.Stats.Request.GetQuery {
    public enum SizeFormat: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case human
        case raw
    }
}
