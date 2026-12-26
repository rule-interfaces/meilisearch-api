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
    public struct Edit: Edit.Interface, Sendable {
        public protocol Interface {
            func create(
                indexUid: String,
                _ query: MeilisearchContracts.API.Indexes.Documents.Edit.Request.CreateQuery,
                _ request: MeilisearchContracts.API.Indexes.Documents.Edit.Request.Create
            ) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView
        }
    }
}

extension MeilisearchContracts.API.Indexes.Documents.Edit: HTTP.Interface {}

extension MeilisearchContracts.API.Indexes.Documents.Edit.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "indexes"
        \.indexUid
        "documents/edit"
        HTTP.Query.form(MeilisearchContracts.API.Indexes.Documents.Edit.Request.CreateQuery.self)
        HTTP.Body.json(MeilisearchContracts.API.Indexes.Documents.Edit.Request.Create.self)
    }
}

extension MeilisearchContracts.API.Indexes.Documents.Edit {
    public enum Request {}
}

extension MeilisearchContracts.API.Indexes.Documents.Edit.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("customMetadata")
        public var customMetadata: String?

        public init(customMetadata: String? = nil) {
            self.customMetadata = customMetadata
        }
    }
}

extension MeilisearchContracts.API.Indexes.Documents.Edit.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var function: String
        public var filter: JSON?
        public var context: JSON?

        public init(function: String, filter: JSON? = nil, context: JSON? = nil) {
            self.function = function
            self.filter = filter
            self.context = context
        }
    }
}
