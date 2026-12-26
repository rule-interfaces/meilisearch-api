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

extension MeilisearchContracts.API.Tasks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cancel: Cancel.Interface, Sendable {
        public protocol Interface {
            func create(_ query: MeilisearchContracts.API.Tasks.Cancel.Request.CreateQuery) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView
        }
    }
}

extension MeilisearchContracts.API.Tasks.Cancel: HTTP.Interface {}

extension MeilisearchContracts.API.Tasks.Cancel.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "tasks/cancel"
        HTTP.Query.form(
            MeilisearchContracts.API.Tasks.Cancel.Request.CreateQuery.self
        ).atLeast(1, "uids") { $0.uids?.count }.atLeast(1, "batchUids") { $0.batchUids?.count }.atLeast(
            1,
            "canceledBy"
        ) { $0.canceledBy?.count }.atLeast(1, "types") { $0.types?.count }.atLeast(1, "statuses") { $0.statuses?.count }.atLeast(1, "indexUids") {
            $0.indexUids?.count
        }
    }
}

extension MeilisearchContracts.API.Tasks.Cancel {
    public enum Request {}
}

extension MeilisearchContracts.API.Tasks.Cancel.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var uids: [Int64]?
        @Named("batchUids")
        public var batchUids: [Int64]?
        @Named("canceledBy")
        public var canceledBy: [Int64]?
        public var types: [MeilisearchContracts.API.Tasks.Cancel.Request.CreateQuery.Types]?
        public var statuses: [MeilisearchContracts.API.Tasks.Cancel.Request.CreateQuery.Statuses]?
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
            uids: [Int64]? = nil,
            batchUids: [Int64]? = nil,
            canceledBy: [Int64]? = nil,
            types: [MeilisearchContracts.API.Tasks.Cancel.Request.CreateQuery.Types]? = nil,
            statuses: [MeilisearchContracts.API.Tasks.Cancel.Request.CreateQuery.Statuses]? = nil,
            indexUids: [String]? = nil,
            afterEnqueuedAt: String? = nil,
            beforeEnqueuedAt: String? = nil,
            afterStartedAt: String? = nil,
            beforeStartedAt: String? = nil,
            afterFinishedAt: String? = nil,
            beforeFinishedAt: String? = nil
        ) {
            self.uids = uids
            self.batchUids = batchUids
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

extension MeilisearchContracts.API.Tasks.Cancel.Request.CreateQuery.Types {
    public var description: String { rawValue }
}

extension MeilisearchContracts.API.Tasks.Cancel.Request.CreateQuery.Statuses {
    public var description: String { rawValue }
}

extension MeilisearchContracts.API.Tasks.Cancel.Request.CreateQuery {
    public enum Types: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case documentAdditionOrUpdate
        case documentEdition
        case documentDeletion
        case settingsUpdate
        case indexCreation
        case indexDeletion
        case indexUpdate
        case indexSwap
        case taskCancelation
        case taskDeletion
        case dumpCreation
        case snapshotCreation
        case export
        case upgradeDatabase
        case indexCompaction
        case networkTopologyChange
        case dsrUpdate
        case dsrClear
    }
}

extension MeilisearchContracts.API.Tasks.Cancel.Request.CreateQuery {
    public enum Statuses: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case enqueued
        case processing
        case succeeded
        case failed
        case canceled
    }
}
