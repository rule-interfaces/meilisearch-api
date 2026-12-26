public import JSON
public import Meilisearch_Types

extension Meilisearch.Path {
    public struct Index: Sendable {
        package let contract: MeilisearchContracts.API
        package let indexUid: String
    }
}

extension Meilisearch.Path {
    public func index(_ indexUid: String) -> Meilisearch.Path.Index { .init(contract: contract, indexUid: indexUid) }
}

extension Meilisearch.Path.Index {
    public func get() async throws(Meilisearch.Failure) -> Meilisearch.IndexView { try await self.contract.indexes.get(indexUid: self.indexUid) }

    public func update(primaryKey: String? = nil, uid: String? = nil) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView {
        try await self.contract.indexes.update(indexUid: self.indexUid, MeilisearchContracts.API.Indexes.Request.Update(primaryKey: primaryKey, uid: uid))
    }

    public func delete() async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView { try await self.contract.indexes.delete(indexUid: self.indexUid) }

    public func compact() async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView { try await self.contract.indexes.compact(indexUid: self.indexUid) }

    public func facetSearch(
        facetName: String,
        facetQuery: String? = nil,
        q: String? = nil,
        vector: [Double]? = nil,
        media: JSON? = nil,
        hybrid: Meilisearch.HybridQuery? = nil,
        filter: JSON? = nil,
        matchingStrategy: MeilisearchContracts.API.Indexes.Request.FacetSearch.MatchingStrategy? = nil,
        attributesToSearchOn: [String]? = nil,
        rankingScoreThreshold: Double? = nil,
        locales: [MeilisearchContracts.API.Indexes.Request.FacetSearch.Locales]? = nil,
        exhaustiveFacetCount: Bool? = nil,
        useNetwork: Bool? = nil
    ) async throws(Meilisearch.Failure) -> Meilisearch.FacetSearchResult {
        try await self.contract.indexes.facetSearch(
            indexUid: self.indexUid,
            MeilisearchContracts.API.Indexes.Request.FacetSearch(
                facetName: facetName,
                facetQuery: facetQuery,
                q: q,
                vector: vector,
                media: media,
                hybrid: hybrid,
                filter: filter,
                matchingStrategy: matchingStrategy,
                attributesToSearchOn: attributesToSearchOn,
                rankingScoreThreshold: rankingScoreThreshold,
                locales: locales,
                exhaustiveFacetCount: exhaustiveFacetCount,
                useNetwork: useNetwork
            )
        )
    }

    public func fields(offset: Int64? = nil, limit: Int64? = nil, filter: Meilisearch.ListFieldsFilter? = nil) async throws(Meilisearch.Failure) -> Meilisearch.FieldPage {
        try await self.contract.indexes.fields(indexUid: self.indexUid, MeilisearchContracts.API.Indexes.Request.Fields(offset: offset, limit: limit, filter: filter))
    }
}
