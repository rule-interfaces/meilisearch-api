public import Meilisearch_Types

extension Meilisearch.Path {
    public struct Dumps: Sendable {
        package let contract: MeilisearchContracts.API
    }
}

extension Meilisearch.Path {
    public var dumps: Meilisearch.Path.Dumps { .init(contract: contract) }
}

extension Meilisearch.Path.Dumps {
    public func create() async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView { try await self.contract.dumps.create() }
}
