public import JSON
public import Meilisearch_Types

extension Meilisearch.Path.Index.Documents {
    public struct DeleteBatch: Sendable {
        package let contract: MeilisearchContracts.API
        package let indexUid: String
    }
}

extension Meilisearch.Path.Index.Documents {
    public var deleteBatch: Meilisearch.Path.Index.Documents.DeleteBatch { .init(contract: contract, indexUid: indexUid) }
}

extension Meilisearch.Path.Index.Documents.DeleteBatch {
    public func create(_ query: MeilisearchContracts.API.Indexes.Documents.DeleteBatch.Request.CreateQuery, _ request: [JSON]) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView {
        try await self.contract.indexes.documents.deleteBatch.create(indexUid: self.indexUid, query, request)
    }
}
