public import Meilisearch_Types

extension Meilisearch.Path.Index.Settings {
    public struct Faceting: Sendable {
        package let contract: MeilisearchContracts.API
        package let indexUid: String
    }
}

extension Meilisearch.Path.Index.Settings {
    public var faceting: Meilisearch.Path.Index.Settings.Faceting { .init(contract: contract, indexUid: indexUid) }
}

extension Meilisearch.Path.Index.Settings.Faceting {
    public func get() async throws(Meilisearch.Failure) -> Meilisearch.FacetingSettings { try await self.contract.indexes.settings.faceting.get(indexUid: self.indexUid) }

    public func update(
        maxValuesPerFacet: Int64? = nil,
        sortFacetValuesBy: [String: MeilisearchContracts.API.Indexes.Settings.Faceting.Request.Update.SortFacetValuesBy]? = nil
    ) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView {
        try await self.contract.indexes.settings.faceting.update(
            indexUid: self.indexUid,
            MeilisearchContracts.API.Indexes.Settings.Faceting.Request.Update(maxValuesPerFacet: maxValuesPerFacet, sortFacetValuesBy: sortFacetValuesBy)
        )
    }

    public func delete() async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView { try await self.contract.indexes.settings.faceting.delete(indexUid: self.indexUid) }
}
