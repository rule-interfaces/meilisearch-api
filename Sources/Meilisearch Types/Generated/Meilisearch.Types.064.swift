public import JSON
public import JSON_Macros

extension Meilisearch {
    public enum Message: Hashable, Sendable, JSON.Coded {
        indirect case exportNoIndexForRemote(Meilisearch.Message.ExportNoIndexForRemote)
        indirect case importFinishedForRemote(Meilisearch.Message.ImportFinishedForRemote)
        indirect case statusChangeForRemote(Meilisearch.Message.StatusChangeForRemote)
        case other(JSON)
    }
}

extension Meilisearch.Message.ExportNoIndexForRemote.TypeValue {
    public var description: String { rawValue }
}

extension Meilisearch.Message.ExportNoIndexForRemote {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case exportNoIndexForRemote
    }
}

extension Meilisearch.Message.ImportFinishedForRemote.TypeValue {
    public var description: String { rawValue }
}

extension Meilisearch.Message.ImportFinishedForRemote {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case importFinishedForRemote
    }
}

extension Meilisearch.Message.StatusChangeForRemote.Status {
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

extension Meilisearch.Message.StatusChangeForRemote.TypeValue {
    public var description: String { rawValue }
}

extension Meilisearch.Message.StatusChangeForRemote {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enqueued
        case processing
        case succeeded
        case failed
        case canceled
        case other(String)
    }
}

extension Meilisearch.Message.StatusChangeForRemote {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case statusChangeForRemote
    }
}

extension Meilisearch.Message {
    public static var coder: Meilisearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("importFinishedForRemote") { return .importFinishedForRemote(try Meilisearch.Message.ImportFinishedForRemote.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("statusChangeForRemote") { return .statusChangeForRemote(try Meilisearch.Message.StatusChangeForRemote.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("exportNoIndexForRemote") { return .exportNoIndexForRemote(try Meilisearch.Message.ExportNoIndexForRemote.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .exportNoIndexForRemote(let value): try Meilisearch.Message.ExportNoIndexForRemote.coder.json(value)
                case .importFinishedForRemote(let value): try Meilisearch.Message.ImportFinishedForRemote.coder.json(value)
                case .statusChangeForRemote(let value): try Meilisearch.Message.StatusChangeForRemote.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Meilisearch.Message {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExportNoIndexForRemote: Hashable, Sendable, JSON.Coded {
        public var remote: String
        public let type: Meilisearch.Message.ExportNoIndexForRemote.TypeValue

        public init(remote: String) {
            self.remote = remote
            self.type = .exportNoIndexForRemote
        }

        private init(remote: String, type: Meilisearch.Message.ExportNoIndexForRemote.TypeValue) {
            self.remote = remote
            self.type = type
        }
    }
}

extension Meilisearch.Message {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImportFinishedForRemote: Hashable, Sendable, JSON.Coded {
        public var remote: String
        public var successful: Bool
        public let type: Meilisearch.Message.ImportFinishedForRemote.TypeValue

        public init(remote: String, successful: Bool) {
            self.remote = remote
            self.successful = successful
            self.type = .importFinishedForRemote
        }

        private init(remote: String, successful: Bool, type: Meilisearch.Message.ImportFinishedForRemote.TypeValue) {
            self.remote = remote
            self.successful = successful
            self.type = type
        }
    }
}

extension Meilisearch.Message {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusChangeForRemote: Hashable, Sendable, JSON.Coded {
        public var remote: String
        public var status: Meilisearch.Message.StatusChangeForRemote.Status
        public let type: Meilisearch.Message.StatusChangeForRemote.TypeValue

        public init(remote: String, status: Meilisearch.Message.StatusChangeForRemote.Status) {
            self.remote = remote
            self.status = status
            self.type = .statusChangeForRemote
        }

        private init(remote: String, status: Meilisearch.Message.StatusChangeForRemote.Status, type: Meilisearch.Message.StatusChangeForRemote.TypeValue) {
            self.remote = remote
            self.status = status
            self.type = type
        }
    }
}
