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
    public struct Tasks: Tasks.Interface, Sendable {
        public protocol Interface {
            var cancel: MeilisearchContracts.API.Tasks.Cancel { get }
            var compact: MeilisearchContracts.API.Tasks.Compact { get }
            var stream: MeilisearchContracts.API.Tasks.Stream { get }
            var documents: MeilisearchContracts.API.Tasks.Documents { get }
            func list(_ query: MeilisearchContracts.API.Tasks.Request.ListQuery) async throws(Meilisearch.Failure) -> Meilisearch.AllTasks
            func delete(_ query: MeilisearchContracts.API.Tasks.Request.DeleteQuery) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView
            func get(taskId: Int64) async throws(Meilisearch.Failure) -> Meilisearch.TaskView
        }
    }
}

extension MeilisearchContracts.API.Tasks: HTTP.Interface {}

extension MeilisearchContracts.API.Tasks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "tasks"
        HTTP.Query.form(MeilisearchContracts.API.Tasks.Request.ListQuery.self)
    }
}

extension MeilisearchContracts.API.Tasks.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "tasks"
        HTTP.Query.form(
            MeilisearchContracts.API.Tasks.Request.DeleteQuery.self
        ).minimum(1, "uids") { $0.uids?.count }.minimum(1, "batchUids") { $0.batchUids?.count }.minimum(
            1,
            "canceledBy"
        ) { $0.canceledBy?.count }.minimum(1, "types") { $0.types?.count }.minimum(1, "statuses") { $0.statuses?.count }.minimum(1, "indexUids") {
            $0.indexUids?.count
        }
    }
}

extension MeilisearchContracts.API.Tasks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("tasks/stream")
        "tasks"
        \.taskId
    }
}

extension MeilisearchContracts.API.Tasks {
    public enum Request {}
}

extension MeilisearchContracts.API.Tasks.Request {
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
        public var statuses: [MeilisearchContracts.API.Tasks.Request.ListQuery.Statuses]?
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
            statuses: [MeilisearchContracts.API.Tasks.Request.ListQuery.Statuses]? = nil,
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

extension MeilisearchContracts.API.Tasks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var uids: [Int64]?
        @Named("batchUids")
        public var batchUids: [Int64]?
        @Named("canceledBy")
        public var canceledBy: [Int64]?
        public var types: [MeilisearchContracts.API.Tasks.Request.DeleteQuery.Types]?
        public var statuses: [MeilisearchContracts.API.Tasks.Request.DeleteQuery.Statuses]?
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
            types: [MeilisearchContracts.API.Tasks.Request.DeleteQuery.Types]? = nil,
            statuses: [MeilisearchContracts.API.Tasks.Request.DeleteQuery.Statuses]? = nil,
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

extension MeilisearchContracts.API.Tasks.Request.ListQuery.Statuses {
    public var description: String { rawValue }
}

extension MeilisearchContracts.API.Tasks.Request.ListQuery {
    public enum Statuses: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case enqueued
        case processing
        case succeeded
        case failed
        case canceled
    }
}

extension MeilisearchContracts.API.Tasks.Request.DeleteQuery.Types {
    public var description: String { rawValue }
}

extension MeilisearchContracts.API.Tasks.Request.DeleteQuery.Statuses {
    public var description: String { rawValue }
}

extension MeilisearchContracts.API.Tasks.Request.DeleteQuery {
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

extension MeilisearchContracts.API.Tasks.Request.DeleteQuery {
    public enum Statuses: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case enqueued
        case processing
        case succeeded
        case failed
        case canceled
    }
}
