public import JSON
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
    public func create(function: String, customMetadata: String? = nil, filter: JSON? = nil, context: JSON? = nil) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView {
        try await self.contract.indexes.documents.edit.create(
            indexUid: self.indexUid,
            MeilisearchContracts.API.Indexes.Documents.Edit.Request.CreateQuery(customMetadata: customMetadata),
            MeilisearchContracts.API.Indexes.Documents.Edit.Request.Create(function: function, filter: filter, context: context)
        )
    }
}
