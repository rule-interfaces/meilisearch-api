import Coder_Macros
public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatSearchParams: Hashable, Sendable, JSON.Coded {
        public var hybrid: Meilisearch.HybridQuery?
        public var limit: Int64?
        public var sort: [String]?
        public var distinct: String?
        @Named("matchingStrategy")
        public var matchingStrategy: Meilisearch.ChatSearchParams.MatchingStrategy?
        @Named("attributesToSearchOn")
        public var attributesToSearchOn: [String]?
        @Named("rankingScoreThreshold")
        public var rankingScoreThreshold: Double?

        public init(
            hybrid: Meilisearch.HybridQuery? = nil,
            limit: Int64? = nil,
            sort: [String]? = nil,
            distinct: String? = nil,
            matchingStrategy: Meilisearch.ChatSearchParams.MatchingStrategy? = nil,
            attributesToSearchOn: [String]? = nil,
            rankingScoreThreshold: Double? = nil
        ) {
            self.hybrid = hybrid
            self.limit = limit
            self.sort = sort
            self.distinct = distinct
            self.matchingStrategy = matchingStrategy
            self.attributesToSearchOn = attributesToSearchOn
            self.rankingScoreThreshold = rankingScoreThreshold
        }
    }
}

extension Meilisearch.ChatSearchParams.MatchingStrategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "last": .last
            case "all": .all
            case "frequency": .frequency
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .last: "last"
        case .all: "all"
        case .frequency: "frequency"
        case .other(let value): value
        }
    }
}

extension Meilisearch.ChatSearchParams {
    public enum MatchingStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case last
        case all
        case frequency
        case other(String)
    }
}
