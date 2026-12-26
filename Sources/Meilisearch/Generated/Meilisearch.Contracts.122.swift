public import Meilisearch_Types

extension Meilisearch.Path.Index.Settings {
    public struct Pagination: Sendable {
        package let contract: MeilisearchContracts.API
        package let indexUid: String
    }
}

extension Meilisearch.Path.Index.Settings {
    public var pagination: Meilisearch.Path.Index.Settings.Pagination { .init(contract: contract, indexUid: indexUid) }
}

extension Meilisearch.Path.Index.Settings.Pagination {
    public func get() async throws(Meilisearch.Failure) -> Meilisearch.PaginationSettings { try await self.contract.indexes.settings.pagination.get(indexUid: self.indexUid) }

    public func update(maxTotalHits: Int64? = nil) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView {
        try await self.contract.indexes.settings.pagination.update(indexUid: self.indexUid, MeilisearchContracts.API.Indexes.Settings.Pagination.Request.Update(maxTotalHits: maxTotalHits))
    }

    public func delete() async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView { try await self.contract.indexes.settings.pagination.delete(indexUid: self.indexUid) }
}
