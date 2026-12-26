public import Byte
public import JSON
public import Meilisearch_Types

extension Meilisearch.Path.Index {
    public struct Documents: Sendable {
        package let contract: MeilisearchContracts.API
        package let indexUid: String
    }
}

extension Meilisearch.Path.Index {
    public var documents: Meilisearch.Path.Index.Documents { .init(contract: contract, indexUid: indexUid) }
}

extension Meilisearch.Path.Index.Documents {
    public func list(
        offset: Int64? = nil,
        limit: Int64? = nil,
        fields: [String]? = nil,
        retrieveVectors: Bool? = nil,
        ids: [String]? = nil,
        filter: String? = nil,
        sort: String? = nil,
        useNetwork: Bool? = nil
    ) async throws(Meilisearch.Failure) -> Meilisearch.ValuePage {
        try await self.contract.indexes.documents.list(
            indexUid: self.indexUid,
            MeilisearchContracts.API.Indexes.Documents.Request.ListQuery(
                offset: offset,
                limit: limit,
                fields: fields,
                retrieveVectors: retrieveVectors,
                ids: ids,
                filter: filter,
                sort: sort,
                useNetwork: useNetwork
            )
        )
    }

    public func create(_ query: MeilisearchContracts.API.Indexes.Documents.Request.CreateQuery, _ request: JSON) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView {
        try await self.contract.indexes.documents.create(indexUid: self.indexUid, query, request)
    }

    public func update(_ query: MeilisearchContracts.API.Indexes.Documents.Request.UpdateQuery, _ request: JSON) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView {
        try await self.contract.indexes.documents.update(indexUid: self.indexUid, query, request)
    }

    public func deleteAll(customMetadata: String? = nil) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView {
        try await self.contract.indexes.documents.deleteAll(indexUid: self.indexUid, MeilisearchContracts.API.Indexes.Documents.Request.DeleteAllQuery(customMetadata: customMetadata))
    }

    public func createNDJSON(_ query: MeilisearchContracts.API.Indexes.Documents.Request.CreateNDJSONQuery, _ request: String) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView {
        try await self.contract.indexes.documents.createNDJSON(indexUid: self.indexUid, query, request)
    }

    public func updateNDJSON(_ query: MeilisearchContracts.API.Indexes.Documents.Request.UpdateNDJSONQuery, _ request: String) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView {
        try await self.contract.indexes.documents.updateNDJSON(indexUid: self.indexUid, query, request)
    }

    public func createCSV(_ query: MeilisearchContracts.API.Indexes.Documents.Request.CreateCSVQuery, _ request: [Byte]) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView {
        try await self.contract.indexes.documents.createCSV(indexUid: self.indexUid, query, request)
    }

    public func updateCSV(_ query: MeilisearchContracts.API.Indexes.Documents.Request.UpdateCSVQuery, _ request: [Byte]) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView {
        try await self.contract.indexes.documents.updateCSV(indexUid: self.indexUid, query, request)
    }
}
