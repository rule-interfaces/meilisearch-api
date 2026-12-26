public import Meilisearch_Types

extension Meilisearch.Path {
    public struct Logs: Sendable {
        package let contract: MeilisearchContracts.API
    }
}

extension Meilisearch.Path {
    public var logs: Meilisearch.Path.Logs { .init(contract: contract) }
}
