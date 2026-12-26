public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageUrl: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var detail: Meilisearch.ImageUrl.Detail?

        public init(url: String, detail: Meilisearch.ImageUrl.Detail? = nil) {
            self.url = url
            self.detail = detail
        }
    }
}

extension Meilisearch.ImageUrl.Detail {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "low": .low
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .low: "low"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension Meilisearch.ImageUrl {
    public enum Detail: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case low
        case high
        case other(String)
    }
}
