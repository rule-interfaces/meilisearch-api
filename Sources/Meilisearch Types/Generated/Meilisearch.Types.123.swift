public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Meilisearch {
    public enum DbTaskNetwork: Hashable, Sendable, JSON.Coded {
        indirect case origin(Meilisearch.DbTaskNetwork.Origin)
        indirect case remoteTasks(Meilisearch.DbTaskNetwork.RemoteTasks)
        indirect case importFrom(Meilisearch.DbTaskNetwork.ImportFrom)
        case other(JSON)
    }
}

extension Meilisearch.DbTaskNetwork {
    public static var coder: Meilisearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Meilisearch.has(json, ["import_from", "network_change"]) { return .importFrom(try Meilisearch.DbTaskNetwork.ImportFrom.coder.parse(json: json)) }
                if json.isObject && Meilisearch.has(json, ["origin"]) { return .origin(try Meilisearch.DbTaskNetwork.Origin.coder.parse(json: json)) }
                if json.isObject && Meilisearch.has(json, ["remote_tasks"]) { return .remoteTasks(try Meilisearch.DbTaskNetwork.RemoteTasks.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .origin(let value): try Meilisearch.DbTaskNetwork.Origin.coder.json(value)
                case .remoteTasks(let value): try Meilisearch.DbTaskNetwork.RemoteTasks.coder.json(value)
                case .importFrom(let value): try Meilisearch.DbTaskNetwork.ImportFrom.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Meilisearch.DbTaskNetwork {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Origin: Hashable, Sendable, JSON.Coded {
        public var origin: Meilisearch.Origin

        public init(origin: Meilisearch.Origin) {
            self.origin = origin
        }
    }
}

extension Meilisearch.DbTaskNetwork {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoteTasks: Hashable, Sendable, JSON.Coded {
        public var remoteTasks: [String: Meilisearch.RemoteTask]
        public var networkVersion: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(remoteTasks: [String: Meilisearch.RemoteTask], networkVersion: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.remoteTasks = remoteTasks
            self.networkVersion = networkVersion
        }
    }
}

extension Meilisearch.DbTaskNetwork {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImportFrom: Hashable, Sendable, JSON.Coded {
        public var importFrom: Meilisearch.ImportData
        public var networkChange: Meilisearch.Origin

        public init(importFrom: Meilisearch.ImportData, networkChange: Meilisearch.Origin) {
            self.importFrom = importFrom
            self.networkChange = networkChange
        }
    }
}
