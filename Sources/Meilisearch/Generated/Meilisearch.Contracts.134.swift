public import JSON
public import Meilisearch_Types

extension Meilisearch.Path.Index {
    public struct Similar: Sendable {
        package let contract: MeilisearchContracts.API
        package let indexUid: String
    }
}

extension Meilisearch.Path.Index {
    public var similar: Meilisearch.Path.Index.Similar { .init(contract: contract, indexUid: indexUid) }
}

extension Meilisearch.Path.Index.Similar {
    public func get(
        id: String,
        embedder: String,
        offset: Int64? = nil,
        limit: Int64? = nil,
        attributesToRetrieve: [String]? = nil,
        retrieveVectors: Bool? = nil,
        filter: String? = nil,
        showRankingScore: Bool? = nil,
        showRankingScoreDetails: Bool? = nil,
        showPerformanceDetails: Bool? = nil,
        rankingScoreThreshold: Double? = nil
    ) async throws(Meilisearch.Failure) -> Meilisearch.SimilarResult {
        try await self.contract.indexes.similar.get(
            indexUid: self.indexUid,
            MeilisearchContracts.API.Indexes.Similar.Request.GetQuery(
                id: id,
                embedder: embedder,
                offset: offset,
                limit: limit,
                attributesToRetrieve: attributesToRetrieve,
                retrieveVectors: retrieveVectors,
                filter: filter,
                showRankingScore: showRankingScore,
                showRankingScoreDetails: showRankingScoreDetails,
                showPerformanceDetails: showPerformanceDetails,
                rankingScoreThreshold: rankingScoreThreshold
            )
        )
    }

    public func create(
        id: String,
        embedder: String,
        offset: Int64? = nil,
        limit: Int64? = nil,
        filter: JSON? = nil,
        attributesToRetrieve: [String]? = nil,
        retrieveVectors: Bool? = nil,
        showRankingScore: Bool? = nil,
        showRankingScoreDetails: Bool? = nil,
        showPerformanceDetails: Bool? = nil,
        rankingScoreThreshold: Double? = nil
    ) async throws(Meilisearch.Failure) -> Meilisearch.SimilarResult {
        try await self.contract.indexes.similar.create(
            indexUid: self.indexUid,
            MeilisearchContracts.API.Indexes.Similar.Request.Create(
                id: id,
                embedder: embedder,
                offset: offset,
                limit: limit,
                filter: filter,
                attributesToRetrieve: attributesToRetrieve,
                retrieveVectors: retrieveVectors,
                showRankingScore: showRankingScore,
                showRankingScoreDetails: showRankingScoreDetails,
                showPerformanceDetails: showPerformanceDetails,
                rankingScoreThreshold: rankingScoreThreshold
            )
        )
    }
}
