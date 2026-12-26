import Coder_Macros
public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FacetingSettings: Hashable, Sendable, JSON.Coded {
        @Named("maxValuesPerFacet")
        public var maxValuesPerFacet: Int64?
        @Named("sortFacetValuesBy")
        public var sortFacetValuesBy: [String: Meilisearch.FacetingSettings.SortFacetValuesBy]?

        public init(maxValuesPerFacet: Int64? = nil, sortFacetValuesBy: [String: Meilisearch.FacetingSettings.SortFacetValuesBy]? = nil) {
            self.maxValuesPerFacet = maxValuesPerFacet
            self.sortFacetValuesBy = sortFacetValuesBy
        }
    }
}

extension Meilisearch.FacetingSettings.SortFacetValuesBy {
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

extension Meilisearch.FacetingSettings {
    public enum SortFacetValuesBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case alpha
        case count
        case sampledCount
        case other(String)
    }
}
