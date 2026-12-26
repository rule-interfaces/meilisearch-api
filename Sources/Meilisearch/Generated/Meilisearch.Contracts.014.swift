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
public import Meilisearch_Types

extension MeilisearchContracts.API.Indexes.Documents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DeleteBatch: DeleteBatch.Interface, Sendable {
        public protocol Interface {
            func create(
                indexUid: String,
                _ query: MeilisearchContracts.API.Indexes.Documents.DeleteBatch.Request.CreateQuery,
                _ request: [JSON]
            ) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView
        }
    }
}

extension MeilisearchContracts.API.Indexes.Documents.DeleteBatch: HTTP.Interface {}

extension MeilisearchContracts.API.Indexes.Documents.DeleteBatch.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "indexes"
        \.indexUid
        "documents/delete-batch"
        HTTP.Query.form(MeilisearchContracts.API.Indexes.Documents.DeleteBatch.Request.CreateQuery.self)
        HTTP.Body.json([JSON].self)
    }
}

extension MeilisearchContracts.API.Indexes.Documents.DeleteBatch {
    public enum Request {}
}

extension MeilisearchContracts.API.Indexes.Documents.DeleteBatch.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("customMetadata")
        public var customMetadata: String?

        public init(customMetadata: String? = nil) {
            self.customMetadata = customMetadata
        }
    }
}
