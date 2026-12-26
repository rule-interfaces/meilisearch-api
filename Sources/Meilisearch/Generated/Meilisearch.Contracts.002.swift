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
import JSON
public import Meilisearch_Types

extension MeilisearchContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batches: Batches.Interface, Sendable {
        public protocol Interface {
            var stream: MeilisearchContracts.API.Batches.Stream { get }
            func list(_ query: MeilisearchContracts.API.Batches.Request.ListQuery) async throws(Meilisearch.Failure) -> Meilisearch.AllBatches
            func get(batchId: String) async throws(Meilisearch.Failure) -> Meilisearch.BatchView
        }
    }
}

extension MeilisearchContracts.API.Batches: HTTP.Interface {}

extension MeilisearchContracts.API.Batches.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "batches"
        HTTP.Query.form(MeilisearchContracts.API.Batches.Request.ListQuery.self)
    }
}

extension MeilisearchContracts.API.Batches.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("batches/stream")
        "batches"
        \.batchId
    }
}

extension MeilisearchContracts.API.Batches {
    public enum Request {}
}

extension MeilisearchContracts.API.Batches.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var from: Int64?
        public var reverse: Bool?
        @Named("batchUids")
        public var batchUids: [Int64]?
        public var uids: [Int64]?
        @Named("canceledBy")
        public var canceledBy: [Int64]?
        public var types: [String]?
        public var statuses: [MeilisearchContracts.API.Batches.Request.ListQuery.Statuses]?
        @Named("indexUids")
        public var indexUids: [String]?
        @Named("afterEnqueuedAt")
        public var afterEnqueuedAt: String?
        @Named("beforeEnqueuedAt")
        public var beforeEnqueuedAt: String?
        @Named("afterStartedAt")
        public var afterStartedAt: String?
        @Named("beforeStartedAt")
        public var beforeStartedAt: String?
        @Named("afterFinishedAt")
        public var afterFinishedAt: String?
        @Named("beforeFinishedAt")
        public var beforeFinishedAt: String?

        public init(
            limit: Int64? = nil,
            from: Int64? = nil,
            reverse: Bool? = nil,
            batchUids: [Int64]? = nil,
            uids: [Int64]? = nil,
            canceledBy: [Int64]? = nil,
            types: [String]? = nil,
            statuses: [MeilisearchContracts.API.Batches.Request.ListQuery.Statuses]? = nil,
            indexUids: [String]? = nil,
            afterEnqueuedAt: String? = nil,
            beforeEnqueuedAt: String? = nil,
            afterStartedAt: String? = nil,
            beforeStartedAt: String? = nil,
            afterFinishedAt: String? = nil,
            beforeFinishedAt: String? = nil
        ) {
            self.limit = limit
            self.from = from
            self.reverse = reverse
            self.batchUids = batchUids
            self.uids = uids
            self.canceledBy = canceledBy
            self.types = types
            self.statuses = statuses
            self.indexUids = indexUids
            self.afterEnqueuedAt = afterEnqueuedAt
            self.beforeEnqueuedAt = beforeEnqueuedAt
            self.afterStartedAt = afterStartedAt
            self.beforeStartedAt = beforeStartedAt
            self.afterFinishedAt = afterFinishedAt
            self.beforeFinishedAt = beforeFinishedAt
        }
    }
}

extension MeilisearchContracts.API.Batches.Request.ListQuery.Statuses {
    public var description: String { rawValue }
}

extension MeilisearchContracts.API.Batches.Request.ListQuery {
    public enum Statuses: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case enqueued
        case processing
        case succeeded
        case failed
        case canceled
    }
}
