public import JSON
public import Meilisearch_Types

extension Meilisearch.Path.Index.Documents {
    public struct Fetch: Sendable {
        package let contract: MeilisearchContracts.API
        package let indexUid: String
    }
}

extension Meilisearch.Path.Index.Documents {
    public var fetch: Meilisearch.Path.Index.Documents.Fetch { .init(contract: contract, indexUid: indexUid) }
}

extension Meilisearch.Path.Index.Documents.Fetch {
    public func create(
        offset: Int64? = nil,
        limit: Int64? = nil,
        fields: [String]? = nil,
        retrieveVectors: Bool? = nil,
        ids: [String]? = nil,
        filter: JSON? = nil,
        sort: [String]? = nil,
        useNetwork: Bool? = nil
    ) async throws(Meilisearch.Failure) -> Meilisearch.ValuePage {
        try await self.contract.indexes.documents.fetch.create(
            indexUid: self.indexUid,
            MeilisearchContracts.API.Indexes.Documents.Fetch.Request.Create(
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
}
