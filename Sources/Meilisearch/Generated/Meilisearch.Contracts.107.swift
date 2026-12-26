public import Meilisearch_Types

extension Meilisearch.Path.Index.Documents {
    public struct Edit: Sendable {
        package let contract: MeilisearchContracts.API
        package let indexUid: String
    }
}

extension Meilisearch.Path.Index.Documents {
    public var edit: Meilisearch.Path.Index.Documents.Edit { .init(contract: contract, indexUid: indexUid) }
}

extension Meilisearch.Path.Index.Documents.Edit {
    public func create(
        _ query: MeilisearchContracts.API.Indexes.Documents.Edit.Request.CreateQuery,
        _ request: MeilisearchContracts.API.Indexes.Documents.Edit.Request.Create
    ) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView {
        try await self.contract.indexes.documents.edit.create(indexUid: self.indexUid, query, request)
    }
}
