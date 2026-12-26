public import Meilisearch_Types

extension Meilisearch.Path.Index.Documents {
    public struct Delete: Sendable {
        package let contract: MeilisearchContracts.API
        package let indexUid: String
    }
}

extension Meilisearch.Path.Index.Documents {
    public var delete: Meilisearch.Path.Index.Documents.Delete { .init(contract: contract, indexUid: indexUid) }
}

extension Meilisearch.Path.Index.Documents.Delete {
    public func create(
        _ query: MeilisearchContracts.API.Indexes.Documents.Delete.Request.CreateQuery,
        _ request: MeilisearchContracts.API.Indexes.Documents.Delete.Request.Create
    ) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView {
        try await self.contract.indexes.documents.delete.create(indexUid: self.indexUid, query, request)
    }
}
