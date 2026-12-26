public import JSON
public import Meilisearch_Types

extension Meilisearch.Path.Index {
    public struct Document: Sendable {
        package let contract: MeilisearchContracts.API
        package let indexUid: String
        package let documentId: String
    }
}

extension Meilisearch.Path.Index {
    public func document(_ documentId: String) -> Meilisearch.Path.Index.Document { .init(contract: contract, indexUid: indexUid, documentId: documentId) }
}

extension Meilisearch.Path.Index.Document {
    public func get(fields: [String]? = nil, retrieveVectors: Bool? = nil, useNetwork: Bool? = nil) async throws(Meilisearch.Failure) -> JSON {
        try await self.contract.indexes.documents.get(
            indexUid: self.indexUid,
            documentId: self.documentId,
            MeilisearchContracts.API.Indexes.Documents.Request.GetQuery(fields: fields, retrieveVectors: retrieveVectors, useNetwork: useNetwork)
        )
    }

    public func deleteOne(customMetadata: String? = nil) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView {
        try await self.contract.indexes.documents.deleteOne(
            indexUid: self.indexUid,
            documentId: self.documentId,
            MeilisearchContracts.API.Indexes.Documents.Request.DeleteOneQuery(customMetadata: customMetadata)
        )
    }
}
