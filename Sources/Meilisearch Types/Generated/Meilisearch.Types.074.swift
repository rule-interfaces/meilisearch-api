import Coder_Macros
public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaskView: Hashable, Sendable, JSON.Coded {
        public var uid: Int64
        public var status: Meilisearch.TaskView.Status
        public var type: Meilisearch.TaskView.TypeValue
        @Named("enqueuedAt")
        public var enqueuedAt: String
        @Named("batchUid")
        public var batchUid: Int64?
        @Named("indexUid")
        public var indexUid: String?
        @Named("canceledBy")
        public var canceledBy: Int64?
        public var details: JSON?
        public var error: Meilisearch.ResponseError?
        public var duration: String?
        @Named("startedAt")
        public var startedAt: String?
        @Named("finishedAt")
        public var finishedAt: String?
        public var network: Meilisearch.DbTaskNetwork?
        @Named("customMetadata")
        public var customMetadata: String?

        public init(
            uid: Int64,
            status: Meilisearch.TaskView.Status,
            type: Meilisearch.TaskView.TypeValue,
            enqueuedAt: String,
            batchUid: Int64? = nil,
            indexUid: String? = nil,
            canceledBy: Int64? = nil,
            details: JSON? = nil,
            error: Meilisearch.ResponseError? = nil,
            duration: String? = nil,
            startedAt: String? = nil,
            finishedAt: String? = nil,
            network: Meilisearch.DbTaskNetwork? = nil,
            customMetadata: String? = nil
        ) {
            self.uid = uid
            self.status = status
            self.type = type
            self.enqueuedAt = enqueuedAt
            self.batchUid = batchUid
            self.indexUid = indexUid
            self.canceledBy = canceledBy
            self.details = details
            self.error = error
            self.duration = duration
            self.startedAt = startedAt
            self.finishedAt = finishedAt
            self.network = network
            self.customMetadata = customMetadata
        }
    }
}

extension Meilisearch.TaskView.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enqueued": .enqueued
            case "processing": .processing
            case "succeeded": .succeeded
            case "failed": .failed
            case "canceled": .canceled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enqueued: "enqueued"
        case .processing: "processing"
        case .succeeded: "succeeded"
        case .failed: "failed"
        case .canceled: "canceled"
        case .other(let value): value
        }
    }
}

extension Meilisearch.TaskView.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "documentAdditionOrUpdate": .documentAdditionOrUpdate
            case "documentEdition": .documentEdition
            case "documentDeletion": .documentDeletion
            case "settingsUpdate": .settingsUpdate
            case "indexCreation": .indexCreation
            case "indexDeletion": .indexDeletion
            case "indexUpdate": .indexUpdate
            case "indexSwap": .indexSwap
            case "taskCancelation": .taskCancelation
            case "taskDeletion": .taskDeletion
            case "dumpCreation": .dumpCreation
            case "snapshotCreation": .snapshotCreation
            case "export": .export
            case "upgradeDatabase": .upgradeDatabase
            case "indexCompaction": .indexCompaction
            case "networkTopologyChange": .networkTopologyChange
            case "dsrUpdate": .dsrUpdate
            case "dsrClear": .dsrClear
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .documentAdditionOrUpdate: "documentAdditionOrUpdate"
        case .documentEdition: "documentEdition"
        case .documentDeletion: "documentDeletion"
        case .settingsUpdate: "settingsUpdate"
        case .indexCreation: "indexCreation"
        case .indexDeletion: "indexDeletion"
        case .indexUpdate: "indexUpdate"
        case .indexSwap: "indexSwap"
        case .taskCancelation: "taskCancelation"
        case .taskDeletion: "taskDeletion"
        case .dumpCreation: "dumpCreation"
        case .snapshotCreation: "snapshotCreation"
        case .export: "export"
        case .upgradeDatabase: "upgradeDatabase"
        case .indexCompaction: "indexCompaction"
        case .networkTopologyChange: "networkTopologyChange"
        case .dsrUpdate: "dsrUpdate"
        case .dsrClear: "dsrClear"
        case .other(let value): value
        }
    }
}

extension Meilisearch.TaskView {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enqueued
        case processing
        case succeeded
        case failed
        case canceled
        case other(String)
    }
}

extension Meilisearch.TaskView {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
        case other(String)
    }
}
