public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SummarizedTaskView: Hashable, Sendable, JSON.Coded {
        @Named("taskUid")
        public var taskUid: Int64
        public var status: Meilisearch.SummarizedTaskView.Status
        public var type: Meilisearch.SummarizedTaskView.TypeValue
        @Named("enqueuedAt")
        public var enqueuedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("indexUid")
        public var indexUid: String?
        @Named("customMetadata")
        public var customMetadata: String?

        public init(
            taskUid: Int64,
            status: Meilisearch.SummarizedTaskView.Status,
            type: Meilisearch.SummarizedTaskView.TypeValue,
            enqueuedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            indexUid: String? = nil,
            customMetadata: String? = nil
        ) {
            self.taskUid = taskUid
            self.status = status
            self.type = type
            self.enqueuedAt = enqueuedAt
            self.indexUid = indexUid
            self.customMetadata = customMetadata
        }
    }
}

extension Meilisearch.SummarizedTaskView.Status {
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

extension Meilisearch.SummarizedTaskView.TypeValue {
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

extension Meilisearch.SummarizedTaskView {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enqueued
        case processing
        case succeeded
        case failed
        case canceled
        case other(String)
    }
}

extension Meilisearch.SummarizedTaskView {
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
