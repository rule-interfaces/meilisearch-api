public import Meilisearch_Types

extension Meilisearch.Path {
    public struct RenderTemplate: Sendable {
        package let contract: MeilisearchContracts.API
    }
}

extension Meilisearch.Path {
    public var renderTemplate: Meilisearch.Path.RenderTemplate { .init(contract: contract) }
}

extension Meilisearch.Path.RenderTemplate {
    public func create(template: Meilisearch.RenderQueryTemplate, input: Meilisearch.RenderQueryInput? = nil) async throws(Meilisearch.Failure) -> Meilisearch.RenderResult {
        try await self.contract.renderTemplate.create(MeilisearchContracts.API.RenderTemplate.Request.Create(template: template, input: input))
    }
}
