public import Coder
public import IETF_RFC_3339
public import Meilisearch_Types

extension Meilisearch.Path {
    public struct Keys: Sendable {
        package let contract: MeilisearchContracts.API
    }
}

extension Meilisearch.Path {
    public var keys: Meilisearch.Path.Keys { .init(contract: contract) }
}

extension Meilisearch.Path.Keys {
    public func list(offset: Int64? = nil, limit: Int64? = nil) async throws(Meilisearch.Failure) -> Meilisearch.KeyPage {
        try await self.contract.keys.list(MeilisearchContracts.API.Keys.Request.ListQuery(offset: offset, limit: limit))
    }

    public func create(
        actions: [MeilisearchContracts.API.Keys.Request.Create.Actions],
        indexes: [String],
        description: String? = nil,
        name: String? = nil,
        uid: String? = nil,
        expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Meilisearch.Failure) -> Meilisearch.KeyView {
        try await self.contract.keys.create(MeilisearchContracts.API.Keys.Request.Create(actions: actions, indexes: indexes, description: description, name: name, uid: uid, expiresAt: expiresAt))
    }
}
