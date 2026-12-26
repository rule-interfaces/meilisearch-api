public import Meilisearch_Types

extension Meilisearch.Path.Logs {
    public struct Stderr: Sendable {
        package let contract: MeilisearchContracts.API
    }
}

extension Meilisearch.Path.Logs {
    public var stderr: Meilisearch.Path.Logs.Stderr { .init(contract: contract) }
}

extension Meilisearch.Path.Logs.Stderr {
    public func create(target: String? = nil) async throws(Meilisearch.Failure) { try await self.contract.logs.stderr.create(MeilisearchContracts.API.Logs.Stderr.Request.Create(target: target)) }
}
