public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HealthResponse: Hashable, Sendable, JSON.Coded {
        public var status: Meilisearch.HealthResponse.Status

        public init(status: Meilisearch.HealthResponse.Status) {
            self.status = status
        }
    }
}

extension Meilisearch.HealthResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "available": .available
            case "mustRestart": .mustRestart
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .available: "available"
        case .mustRestart: "mustRestart"
        case .other(let value): value
        }
    }
}

extension Meilisearch.HealthResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case available
        case mustRestart
        case other(String)
    }
}
