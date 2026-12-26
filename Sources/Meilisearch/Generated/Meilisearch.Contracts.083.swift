public import Meilisearch_Types

extension Meilisearch.Path {
    public struct MultiSearch: Sendable {
        package let contract: MeilisearchContracts.API
    }
}

extension Meilisearch.Path {
    public var multiSearch: Meilisearch.Path.MultiSearch { .init(contract: contract) }
}

extension Meilisearch.Path.MultiSearch {
    public func create(queries: [Meilisearch.SearchQueryWithIndex], federation: Meilisearch.Federation? = nil) async throws(Meilisearch.Failure) -> MeilisearchContracts.API.MultiSearch.Reply.Create {
        try await self.contract.multiSearch.create(MeilisearchContracts.API.MultiSearch.Request.Create(queries: queries, federation: federation))
    }
}
