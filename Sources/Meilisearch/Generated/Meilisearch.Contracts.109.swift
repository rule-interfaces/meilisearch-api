public import Form
public import JSON
public import Meilisearch_Types

extension Meilisearch.Path.Index {
    public struct Search: Sendable {
        package let contract: MeilisearchContracts.API
        package let indexUid: String
    }
}

extension Meilisearch.Path.Index {
    public var search: Meilisearch.Path.Index.Search { .init(contract: contract, indexUid: indexUid) }
}

extension Meilisearch.Path.Index.Search {
    public func get(
        q: String? = nil,
        offset: Int64? = nil,
        limit: Int64? = nil,
        page: Int64? = nil,
        hitsPerPage: Int64? = nil,
        attributesToRetrieve: Meilisearch.Joined<String>? = nil,
        attributesToCrop: Meilisearch.Joined<String>? = nil,
        cropLength: Int64? = nil,
        cropMarker: String? = nil,
        attributesToHighlight: Meilisearch.Joined<String>? = nil,
        highlightPreTag: String? = nil,
        highlightPostTag: String? = nil,
        showMatchesPosition: Bool? = nil,
        filter: String? = nil,
        sort: String? = nil,
        distinct: String? = nil,
        facets: Meilisearch.Joined<String>? = nil,
        matchingStrategy: MeilisearchContracts.API.Indexes.Search.Request.GetQuery.MatchingStrategy? = nil,
        attributesToSearchOn: Meilisearch.Joined<String>? = nil,
        rankingScoreThreshold: Double? = nil,
        locales: Meilisearch.Joined<MeilisearchContracts.API.Indexes.Search.Request.GetQuery.Locales>? = nil,
        hybridEmbedder: String? = nil,
        hybridSemanticRatio: Double? = nil,
        vector: Meilisearch.Joined<Double>? = nil,
        retrieveVectors: Bool? = nil,
        personalizeUserContext: String? = nil,
        useNetwork: Bool? = nil,
        showRankingScore: Bool? = nil,
        showRankingScoreDetails: Bool? = nil,
        showPerformanceDetails: Bool? = nil
    ) async throws(Meilisearch.Failure) -> Meilisearch.SearchResult {
        try await self.contract.indexes.search.get(
            indexUid: self.indexUid,
            MeilisearchContracts.API.Indexes.Search.Request.GetQuery(
                q: q,
                offset: offset,
                limit: limit,
                page: page,
                hitsPerPage: hitsPerPage,
                attributesToRetrieve: attributesToRetrieve,
                attributesToCrop: attributesToCrop,
                cropLength: cropLength,
                cropMarker: cropMarker,
                attributesToHighlight: attributesToHighlight,
                highlightPreTag: highlightPreTag,
                highlightPostTag: highlightPostTag,
                showMatchesPosition: showMatchesPosition,
                filter: filter,
                sort: sort,
                distinct: distinct,
                facets: facets,
                matchingStrategy: matchingStrategy,
                attributesToSearchOn: attributesToSearchOn,
                rankingScoreThreshold: rankingScoreThreshold,
                locales: locales,
                hybridEmbedder: hybridEmbedder,
                hybridSemanticRatio: hybridSemanticRatio,
                vector: vector,
                retrieveVectors: retrieveVectors,
                personalizeUserContext: personalizeUserContext,
                useNetwork: useNetwork,
                showRankingScore: showRankingScore,
                showRankingScoreDetails: showRankingScoreDetails,
                showPerformanceDetails: showPerformanceDetails
            )
        )
    }

    public func create(
        q: String? = nil,
        offset: Int64? = nil,
        limit: Int64? = nil,
        page: Int64? = nil,
        hitsPerPage: Int64? = nil,
        attributesToRetrieve: [String]? = nil,
        attributesToCrop: [String]? = nil,
        cropLength: Int64? = nil,
        cropMarker: String? = nil,
        attributesToHighlight: [String]? = nil,
        highlightPreTag: String? = nil,
        highlightPostTag: String? = nil,
        showMatchesPosition: Bool? = nil,
        filter: JSON? = nil,
        sort: [String]? = nil,
        distinct: String? = nil,
        facets: [String]? = nil,
        matchingStrategy: MeilisearchContracts.API.Indexes.Search.Request.Create.MatchingStrategy? = nil,
        attributesToSearchOn: [String]? = nil,
        rankingScoreThreshold: Double? = nil,
        locales: [MeilisearchContracts.API.Indexes.Search.Request.Create.Locales]? = nil,
        hybrid: Meilisearch.HybridQuery? = nil,
        vector: [Double]? = nil,
        retrieveVectors: Bool? = nil,
        media: JSON? = nil,
        personalize: Meilisearch.Personalize? = nil,
        useNetwork: Bool? = nil,
        showRankingScore: Bool? = nil,
        showRankingScoreDetails: Bool? = nil,
        showPerformanceDetails: Bool? = nil,
        inlineRule: Meilisearch.InlineDynamicSearchRule? = nil
    ) async throws(Meilisearch.Failure) -> Meilisearch.SearchResult {
        try await self.contract.indexes.search.create(
            indexUid: self.indexUid,
            MeilisearchContracts.API.Indexes.Search.Request.Create(
                q: q,
                offset: offset,
                limit: limit,
                page: page,
                hitsPerPage: hitsPerPage,
                attributesToRetrieve: attributesToRetrieve,
                attributesToCrop: attributesToCrop,
                cropLength: cropLength,
                cropMarker: cropMarker,
                attributesToHighlight: attributesToHighlight,
                highlightPreTag: highlightPreTag,
                highlightPostTag: highlightPostTag,
                showMatchesPosition: showMatchesPosition,
                filter: filter,
                sort: sort,
                distinct: distinct,
                facets: facets,
                matchingStrategy: matchingStrategy,
                attributesToSearchOn: attributesToSearchOn,
                rankingScoreThreshold: rankingScoreThreshold,
                locales: locales,
                hybrid: hybrid,
                vector: vector,
                retrieveVectors: retrieveVectors,
                media: media,
                personalize: personalize,
                useNetwork: useNetwork,
                showRankingScore: showRankingScore,
                showRankingScoreDetails: showRankingScoreDetails,
                showPerformanceDetails: showPerformanceDetails,
                inlineRule: inlineRule
            )
        )
    }
}
