public import Meilisearch_Types

extension Meilisearch.Path {
    public struct Version: Sendable {
        package let contract: MeilisearchContracts.API
    }
}

extension Meilisearch.Path {
    public var version: Meilisearch.Path.Version { .init(contract: contract) }
}

extension Meilisearch.Path.Version {
    public func get() async throws(Meilisearch.Failure) -> Meilisearch.VersionResponse { try await self.contract.version.get() }
}
