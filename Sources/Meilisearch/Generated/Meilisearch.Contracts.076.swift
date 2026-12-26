public import Meilisearch_Types

extension Meilisearch.Path {
    public struct Indexes: Sendable {
        package let contract: MeilisearchContracts.API
    }
}

extension Meilisearch.Path {
    public var indexes: Meilisearch.Path.Indexes { .init(contract: contract) }
}

extension Meilisearch.Path.Indexes {
    public func list(offset: Int64? = nil, limit: Int64? = nil) async throws(Meilisearch.Failure) -> Meilisearch.IndexPage {
        try await self.contract.indexes.list(MeilisearchContracts.API.Indexes.Request.ListQuery(offset: offset, limit: limit))
    }

    public func create(uid: String, primaryKey: String? = nil) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView {
        try await self.contract.indexes.create(MeilisearchContracts.API.Indexes.Request.Create(uid: uid, primaryKey: primaryKey))
    }
}
