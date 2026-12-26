import Coder_Macros
public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldFilterableConfig: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        @Named("sortBy")
        public var sortBy: Meilisearch.FieldFilterableConfig.SortBy
        @Named("facetSearch")
        public var facetSearch: Bool
        public var equality: Bool
        public var comparison: Bool

        public init(enabled: Bool, sortBy: Meilisearch.FieldFilterableConfig.SortBy, facetSearch: Bool, equality: Bool, comparison: Bool) {
            self.enabled = enabled
            self.sortBy = sortBy
            self.facetSearch = facetSearch
            self.equality = equality
            self.comparison = comparison
        }
    }
}

extension Meilisearch.FieldFilterableConfig.SortBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "alpha": .alpha
            case "count": .count
            case "sampledCount": .sampledCount
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .alpha: "alpha"
        case .count: "count"
        case .sampledCount: "sampledCount"
        case .other(let value): value
        }
    }
}

extension Meilisearch.FieldFilterableConfig {
    public enum SortBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case alpha
        case count
        case sampledCount
        case other(String)
    }
}
