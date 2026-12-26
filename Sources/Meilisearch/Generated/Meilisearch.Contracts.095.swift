public import Meilisearch_Types

extension Meilisearch.Path {
    public struct Webhooks: Sendable {
        package let contract: MeilisearchContracts.API
    }
}

extension Meilisearch.Path {
    public var webhooks: Meilisearch.Path.Webhooks { .init(contract: contract) }
}

extension Meilisearch.Path.Webhooks {
    public func list() async throws(Meilisearch.Failure) -> Meilisearch.WebhookResults { try await self.contract.webhooks.list() }

    public func create(url: String? = nil, headers: [String: String]? = nil) async throws(Meilisearch.Failure) -> Meilisearch.WebhookWithMetadataRedactedAuthorization {
        try await self.contract.webhooks.create(MeilisearchContracts.API.Webhooks.Request.Create(url: url, headers: headers))
    }
}
