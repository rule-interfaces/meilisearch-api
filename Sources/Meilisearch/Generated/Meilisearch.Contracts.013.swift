import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Meilisearch_Types

extension MeilisearchContracts.API.Indexes.Documents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Delete: Delete.Interface, Sendable {
        public protocol Interface {
            func create(
                indexUid: String,
                _ query: MeilisearchContracts.API.Indexes.Documents.Delete.Request.CreateQuery,
                _ request: MeilisearchContracts.API.Indexes.Documents.Delete.Request.Create
            ) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView
        }
    }
}

extension MeilisearchContracts.API.Indexes.Documents.Delete: HTTP.Interface {}

extension MeilisearchContracts.API.Indexes.Documents.Delete.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "indexes"
        \.indexUid
        "documents/delete"
        HTTP.Query.form(MeilisearchContracts.API.Indexes.Documents.Delete.Request.CreateQuery.self)
        HTTP.Body.json(MeilisearchContracts.API.Indexes.Documents.Delete.Request.Create.self)
    }
}

extension MeilisearchContracts.API.Indexes.Documents.Delete {
    public enum Request {}
}

extension MeilisearchContracts.API.Indexes.Documents.Delete.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("customMetadata")
        public var customMetadata: String?

        public init(customMetadata: String? = nil) {
            self.customMetadata = customMetadata
        }
    }
}

extension MeilisearchContracts.API.Indexes.Documents.Delete.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var filter: JSON

        public init(filter: JSON) {
            self.filter = filter
        }
    }
}
