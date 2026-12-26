public import Coder
public import IETF_RFC_9562
public import Meilisearch_Types

extension Meilisearch.Path {
    public struct Webhook: Sendable {
        package let contract: MeilisearchContracts.API
        package let uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Meilisearch.Path {
    public func webhook(_ uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Meilisearch.Path.Webhook { .init(contract: contract, uuid: uuid) }
}

extension Meilisearch.Path.Webhook {
    public func get() async throws(Meilisearch.Failure) -> Meilisearch.WebhookWithMetadataRedactedAuthorization { try await self.contract.webhooks.get(uuid: self.uuid) }

    public func update(url: String? = nil, headers: [String: String]? = nil) async throws(Meilisearch.Failure) -> Meilisearch.WebhookWithMetadataRedactedAuthorization {
        try await self.contract.webhooks.update(uuid: self.uuid, MeilisearchContracts.API.Webhooks.Request.Update(url: url, headers: headers))
    }

    public func delete() async throws(Meilisearch.Failure) { try await self.contract.webhooks.delete(uuid: self.uuid) }
}
