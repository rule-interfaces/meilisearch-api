public import Meilisearch_Types

extension Meilisearch.Path {
    public struct SwapIndexes: Sendable {
        package let contract: MeilisearchContracts.API
    }
}

extension Meilisearch.Path {
    public var swapIndexes: Meilisearch.Path.SwapIndexes { .init(contract: contract) }
}

extension Meilisearch.Path.SwapIndexes {
    public func create(_ request: [Meilisearch.SwapIndexesPayload]) async throws(Meilisearch.Failure) -> Meilisearch.SummarizedTaskView { try await self.contract.swapIndexes.create(request) }
}
