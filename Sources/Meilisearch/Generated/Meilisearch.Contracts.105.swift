public import JSON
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
    public func create(filter: JSON, customMetadata: String? = nil) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView {
        try await self.contract.indexes.documents.delete.create(
            indexUid: self.indexUid,
            MeilisearchContracts.API.Indexes.Documents.Delete.Request.CreateQuery(customMetadata: customMetadata),
            MeilisearchContracts.API.Indexes.Documents.Delete.Request.Create(filter: filter)
        )
    }
}
