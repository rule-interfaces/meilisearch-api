public import Meilisearch_Types

extension Meilisearch.Path {
    public struct Chats: Sendable {
        package let contract: MeilisearchContracts.API
    }
}

extension Meilisearch.Path {
    public var chats: Meilisearch.Path.Chats { .init(contract: contract) }
}

extension Meilisearch.Path.Chats {
    public func list() async throws(Meilisearch.Failure) -> Meilisearch.Chats { try await self.contract.chats.list() }
}
