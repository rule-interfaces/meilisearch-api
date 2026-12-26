import Coder_Macros
public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaskCompactionSummary: Hashable, Sendable, JSON.Coded {
        public var status: Meilisearch.TaskCompactionSummary.Status
        @Named("preSize")
        public var preSize: String?
        @Named("postSize")
        public var postSize: String?
        @Named("actionRequired")
        public var actionRequired: String?
        @Named("errorMessage")
        public var errorMessage: String?

        public init(status: Meilisearch.TaskCompactionSummary.Status, preSize: String? = nil, postSize: String? = nil, actionRequired: String? = nil, errorMessage: String? = nil) {
            self.status = status
            self.preSize = preSize
            self.postSize = postSize
            self.actionRequired = actionRequired
            self.errorMessage = errorMessage
        }
    }
}

extension Meilisearch.TaskCompactionSummary.Status {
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

extension Meilisearch.TaskCompactionSummary {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enqueued
        case processing
        case succeeded
        case failed
        case canceled
        case other(String)
    }
}
