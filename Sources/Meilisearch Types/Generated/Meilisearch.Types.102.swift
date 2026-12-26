import Coder_Macros
public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchHit: Hashable, Sendable, JSON.Coded {
        @Named("_formatted")
        public var formatted: JSON?
        @Named("_matchesPosition")
        public var matchesPosition: [String: [Meilisearch.MatchBounds]]?
        @Named("_rankingScore")
        public var rankingScore: Double?
        @Named("_rankingScoreDetails")
        public var rankingScoreDetails: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(
            formatted: JSON? = nil,
            matchesPosition: [String: [Meilisearch.MatchBounds]]? = nil,
            rankingScore: Double? = nil,
            rankingScoreDetails: JSON? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.formatted = formatted
            self.matchesPosition = matchesPosition
            self.rankingScore = rankingScore
            self.rankingScoreDetails = rankingScoreDetails
            self.additional = additional
        }
    }
}
