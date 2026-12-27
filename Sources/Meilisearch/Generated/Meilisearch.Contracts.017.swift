public import Byte
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Meilisearch_Types

extension MeilisearchContracts.API.Indexes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Documents: Documents.Interface, Sendable {
        public protocol Interface {
            var delete: MeilisearchContracts.API.Indexes.Documents.Delete { get }
            var deleteBatch: MeilisearchContracts.API.Indexes.Documents.DeleteBatch { get }
            var edit: MeilisearchContracts.API.Indexes.Documents.Edit { get }
            var fetch: MeilisearchContracts.API.Indexes.Documents.Fetch { get }
            func list(indexUid: String, _ query: MeilisearchContracts.API.Indexes.Documents.Request.ListQuery) async throws(Meilisearch.Failure) -> Meilisearch.ValuePage
            func create(indexUid: String, _ query: MeilisearchContracts.API.Indexes.Documents.Request.CreateQuery, _ request: JSON) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView
            func update(indexUid: String, _ query: MeilisearchContracts.API.Indexes.Documents.Request.UpdateQuery, _ request: JSON) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView
            func deleteAll(indexUid: String, _ query: MeilisearchContracts.API.Indexes.Documents.Request.DeleteAllQuery) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView
            func get(indexUid: String, documentId: String, _ query: MeilisearchContracts.API.Indexes.Documents.Request.GetQuery) async throws(Meilisearch.Failure) -> JSON
            func deleteOne(
                indexUid: String,
                documentId: String,
                _ query: MeilisearchContracts.API.Indexes.Documents.Request.DeleteOneQuery
            ) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView
            func createNDJSON(
                indexUid: String,
                _ query: MeilisearchContracts.API.Indexes.Documents.Request.CreateNDJSONQuery,
                _ request: [Byte]
            ) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView
            func createCSV(
                indexUid: String,
                _ query: MeilisearchContracts.API.Indexes.Documents.Request.CreateCSVQuery,
                _ request: [Byte]
            ) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView
            func updateNDJSON(
                indexUid: String,
                _ query: MeilisearchContracts.API.Indexes.Documents.Request.UpdateNDJSONQuery,
                _ request: [Byte]
            ) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView
            func updateCSV(
                indexUid: String,
                _ query: MeilisearchContracts.API.Indexes.Documents.Request.UpdateCSVQuery,
                _ request: [Byte]
            ) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView
        }
    }
}

extension MeilisearchContracts.API.Indexes.Documents: HTTP.Interface {}

extension MeilisearchContracts.API.Indexes.Documents.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "indexes"
        \.indexUid
        "documents"
        HTTP.Query.form(MeilisearchContracts.API.Indexes.Documents.Request.ListQuery.self)
    }
}

extension MeilisearchContracts.API.Indexes.Documents.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "indexes"
        \.indexUid
        "documents"
        HTTP.Query.form(MeilisearchContracts.API.Indexes.Documents.Request.CreateQuery.self)
        HTTP.Body.json(JSON.self)
    }
}

extension MeilisearchContracts.API.Indexes.Documents.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "indexes"
        \.indexUid
        "documents"
        HTTP.Query.form(MeilisearchContracts.API.Indexes.Documents.Request.UpdateQuery.self)
        HTTP.Body.json(JSON.self)
    }
}

extension MeilisearchContracts.API.Indexes.Documents.DeleteAll: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "indexes"
        \.indexUid
        "documents"
        HTTP.Query.form(MeilisearchContracts.API.Indexes.Documents.Request.DeleteAllQuery.self)
    }
}

extension MeilisearchContracts.API.Indexes.Documents.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "indexes"
        \.indexUid
        "documents"
        \.documentId
        HTTP.Query.form(MeilisearchContracts.API.Indexes.Documents.Request.GetQuery.self)
    }
}

extension MeilisearchContracts.API.Indexes.Documents.DeleteOne: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "indexes"
        \.indexUid
        "documents"
        \.documentId
        HTTP.Query.form(MeilisearchContracts.API.Indexes.Documents.Request.DeleteOneQuery.self)
    }
}

extension MeilisearchContracts.API.Indexes.Documents.CreateNDJSON: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "indexes"
        \.indexUid
        "documents"
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "Content-Type"), .init(unchecked: "application/x-ndjson"))
        HTTP.Query.form(MeilisearchContracts.API.Indexes.Documents.Request.CreateNDJSONQuery.self)
        HTTP.Body.Coded(HTTP.Body.Octets(type: "application", subtype: "x-ndjson"))
    }
}

extension MeilisearchContracts.API.Indexes.Documents.CreateCSV: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "indexes"
        \.indexUid
        "documents"
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "Content-Type"), .init(unchecked: "text/csv"))
        HTTP.Query.form(MeilisearchContracts.API.Indexes.Documents.Request.CreateCSVQuery.self)
        HTTP.Body.Coded(HTTP.Body.Octets(type: "text", subtype: "csv"))
    }
}

extension MeilisearchContracts.API.Indexes.Documents.UpdateNDJSON: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "indexes"
        \.indexUid
        "documents"
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "Content-Type"), .init(unchecked: "application/x-ndjson"))
        HTTP.Query.form(MeilisearchContracts.API.Indexes.Documents.Request.UpdateNDJSONQuery.self)
        HTTP.Body.Coded(HTTP.Body.Octets(type: "application", subtype: "x-ndjson"))
    }
}

extension MeilisearchContracts.API.Indexes.Documents.UpdateCSV: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "indexes"
        \.indexUid
        "documents"
        HTTP.Header.Exact<HTTP.Router.Request>(.init(unchecked: "Content-Type"), .init(unchecked: "text/csv"))
        HTTP.Query.form(MeilisearchContracts.API.Indexes.Documents.Request.UpdateCSVQuery.self)
        HTTP.Body.Coded(HTTP.Body.Octets(type: "text", subtype: "csv"))
    }
}

extension MeilisearchContracts.API.Indexes.Documents {
    public enum Request {}
}

extension MeilisearchContracts.API.Indexes.Documents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var offset: Int64?
        public var limit: Int64?
        public var fields: [String]?
        @Named("retrieveVectors")
        public var retrieveVectors: Bool?
        public var ids: [String]?
        public var filter: String?
        public var sort: String?
        @Named("useNetwork")
        public var useNetwork: Bool?

        public init(
            offset: Int64? = nil,
            limit: Int64? = nil,
            fields: [String]? = nil,
            retrieveVectors: Bool? = nil,
            ids: [String]? = nil,
            filter: String? = nil,
            sort: String? = nil,
            useNetwork: Bool? = nil
        ) {
            self.offset = offset
            self.limit = limit
            self.fields = fields
            self.retrieveVectors = retrieveVectors
            self.ids = ids
            self.filter = filter
            self.sort = sort
            self.useNetwork = useNetwork
        }
    }
}

extension MeilisearchContracts.API.Indexes.Documents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("primaryKey")
        public var primaryKey: String?
        @Named("customMetadata")
        public var customMetadata: String?
        @Named("skipCreation")
        public var skipCreation: Bool?

        public init(primaryKey: String? = nil, customMetadata: String? = nil, skipCreation: Bool? = nil) {
            self.primaryKey = primaryKey
            self.customMetadata = customMetadata
            self.skipCreation = skipCreation
        }
    }
}

extension MeilisearchContracts.API.Indexes.Documents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("primaryKey")
        public var primaryKey: String?
        @Named("customMetadata")
        public var customMetadata: String?
        @Named("skipCreation")
        public var skipCreation: Bool?

        public init(primaryKey: String? = nil, customMetadata: String? = nil, skipCreation: Bool? = nil) {
            self.primaryKey = primaryKey
            self.customMetadata = customMetadata
            self.skipCreation = skipCreation
        }
    }
}

extension MeilisearchContracts.API.Indexes.Documents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteAllQuery: Hashable, Sendable, Form.Coded {
        @Named("customMetadata")
        public var customMetadata: String?

        public init(customMetadata: String? = nil) {
            self.customMetadata = customMetadata
        }
    }
}

extension MeilisearchContracts.API.Indexes.Documents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: [String]?
        @Named("retrieveVectors")
        public var retrieveVectors: Bool?
        @Named("useNetwork")
        public var useNetwork: Bool?

        public init(fields: [String]? = nil, retrieveVectors: Bool? = nil, useNetwork: Bool? = nil) {
            self.fields = fields
            self.retrieveVectors = retrieveVectors
            self.useNetwork = useNetwork
        }
    }
}

extension MeilisearchContracts.API.Indexes.Documents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteOneQuery: Hashable, Sendable, Form.Coded {
        @Named("customMetadata")
        public var customMetadata: String?

        public init(customMetadata: String? = nil) {
            self.customMetadata = customMetadata
        }
    }
}

extension MeilisearchContracts.API.Indexes.Documents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateNDJSONQuery: Hashable, Sendable, Form.Coded {
        @Named("primaryKey")
        public var primaryKey: String?
        @Named("customMetadata")
        public var customMetadata: String?
        @Named("skipCreation")
        public var skipCreation: Bool?

        public init(primaryKey: String? = nil, customMetadata: String? = nil, skipCreation: Bool? = nil) {
            self.primaryKey = primaryKey
            self.customMetadata = customMetadata
            self.skipCreation = skipCreation
        }
    }
}

extension MeilisearchContracts.API.Indexes.Documents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateCSVQuery: Hashable, Sendable, Form.Coded {
        @Named("primaryKey")
        public var primaryKey: String?
        @Named("csvDelimiter")
        public var csvDelimiter: String?
        @Named("customMetadata")
        public var customMetadata: String?
        @Named("skipCreation")
        public var skipCreation: Bool?

        public init(primaryKey: String? = nil, csvDelimiter: String? = nil, customMetadata: String? = nil, skipCreation: Bool? = nil) {
            self.primaryKey = primaryKey
            self.csvDelimiter = csvDelimiter
            self.customMetadata = customMetadata
            self.skipCreation = skipCreation
        }
    }
}

extension MeilisearchContracts.API.Indexes.Documents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateNDJSONQuery: Hashable, Sendable, Form.Coded {
        @Named("primaryKey")
        public var primaryKey: String?
        @Named("customMetadata")
        public var customMetadata: String?
        @Named("skipCreation")
        public var skipCreation: Bool?

        public init(primaryKey: String? = nil, customMetadata: String? = nil, skipCreation: Bool? = nil) {
            self.primaryKey = primaryKey
            self.customMetadata = customMetadata
            self.skipCreation = skipCreation
        }
    }
}

extension MeilisearchContracts.API.Indexes.Documents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateCSVQuery: Hashable, Sendable, Form.Coded {
        @Named("primaryKey")
        public var primaryKey: String?
        @Named("csvDelimiter")
        public var csvDelimiter: String?
        @Named("customMetadata")
        public var customMetadata: String?
        @Named("skipCreation")
        public var skipCreation: Bool?

        public init(primaryKey: String? = nil, csvDelimiter: String? = nil, customMetadata: String? = nil, skipCreation: Bool? = nil) {
            self.primaryKey = primaryKey
            self.csvDelimiter = csvDelimiter
            self.customMetadata = customMetadata
            self.skipCreation = skipCreation
        }
    }
}
