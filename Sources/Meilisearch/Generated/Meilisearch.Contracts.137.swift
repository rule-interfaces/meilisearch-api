public import Meilisearch_Types

extension Meilisearch.Path {
    public struct Key: Sendable {
        package let contract: MeilisearchContracts.API
        package let key: String
    }
}

extension Meilisearch.Path {
    public func key(_ key: String) -> Meilisearch.Path.Key { .init(contract: contract, key: key) }
}

extension Meilisearch.Path.Key {
    public func get() async throws(Meilisearch.Failure) -> Meilisearch.KeyView { try await self.contract.keys.get(key: self.key) }

    public func update(description: String? = nil, name: String? = nil) async throws(Meilisearch.Failure) -> Meilisearch.KeyView {
        try await self.contract.keys.update(key: self.key, MeilisearchContracts.API.Keys.Request.Update(description: description, name: name))
    }

    public func delete() async throws(Meilisearch.Failure) { try await self.contract.keys.delete(key: self.key) }
}
