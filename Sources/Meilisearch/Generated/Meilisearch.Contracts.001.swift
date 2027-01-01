public import Async_Sequence
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
public import HTTP_Router_Stream
import IETF_RFC_9110
public import Interface
public import Meilisearch_Types

extension MeilisearchContracts.API.Batches {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stream: Stream.Interface, Sendable {
        public protocol Interface {
            func get(_ query: MeilisearchContracts.API.Batches.Stream.Request.GetQuery) async throws(Meilisearch.Failure) -> Async.Sequence.Witness<Meilisearch.BatchView, Meilisearch.Failure>
        }
    }
}

extension MeilisearchContracts.API.Batches.Stream: HTTP.Interface {}

extension MeilisearchContracts.API.Batches.Stream.Get: HTTP.Streaming {
    public typealias Part = Meilisearch.BatchView

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "batches/stream"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "text/event-stream"))
        HTTP.Query.form(MeilisearchContracts.API.Batches.Stream.Request.GetQuery.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.events) }
}

extension MeilisearchContracts.API.Batches.Stream {
    public enum Request {}
}

extension MeilisearchContracts.API.Batches.Stream.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("batchUids")
        public var batchUids: [Int64]?
        public var uids: [Int64]?
        @Named("canceledBy")
        public var canceledBy: [Int64]?
        public var types: [String]?
        public var statuses: [MeilisearchContracts.API.Batches.Stream.Request.GetQuery.Statuses]?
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
            batchUids: [Int64]? = nil,
            uids: [Int64]? = nil,
            canceledBy: [Int64]? = nil,
            types: [String]? = nil,
            statuses: [MeilisearchContracts.API.Batches.Stream.Request.GetQuery.Statuses]? = nil,
            indexUids: [String]? = nil,
            afterEnqueuedAt: String? = nil,
            beforeEnqueuedAt: String? = nil,
            afterStartedAt: String? = nil,
            beforeStartedAt: String? = nil,
            afterFinishedAt: String? = nil,
            beforeFinishedAt: String? = nil
        ) {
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

extension MeilisearchContracts.API.Batches.Stream.Request.GetQuery.Statuses {
    public var description: String { rawValue }
}

extension MeilisearchContracts.API.Batches.Stream.Request.GetQuery {
    public enum Statuses: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case enqueued
        case processing
        case succeeded
        case failed
        case canceled
    }
}
