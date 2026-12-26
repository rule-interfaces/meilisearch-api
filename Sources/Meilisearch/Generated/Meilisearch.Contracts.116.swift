public import Meilisearch_Types

extension Meilisearch.Path.Index.Settings {
    public struct FacetSearch: Sendable {
        package let contract: MeilisearchContracts.API
        package let indexUid: String
    }
}

extension Meilisearch.Path.Index.Settings {
    public var facetSearch: Meilisearch.Path.Index.Settings.FacetSearch { .init(contract: contract, indexUid: indexUid) }
}

extension Meilisearch.Path.Index.Settings.FacetSearch {
    public func get() async throws(Meilisearch.Failure) -> Bool { try await self.contract.indexes.settings.facetSearch.get(indexUid: self.indexUid) }

    public func replace(_ request: Bool) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView {
        try await self.contract.indexes.settings.facetSearch.replace(indexUid: self.indexUid, request)
    }

    public func delete() async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView { try await self.contract.indexes.settings.facetSearch.delete(indexUid: self.indexUid) }
}
