public import Meilisearch_Types

extension Meilisearch {
    public struct Path: Sendable {
        package let contract: MeilisearchContracts.API

        public init(_ api: MeilisearchContracts.API) { contract = api }
    }
}
