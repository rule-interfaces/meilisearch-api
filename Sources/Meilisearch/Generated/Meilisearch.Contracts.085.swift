public import Meilisearch_Types

extension Meilisearch.Path.Network {
    public struct Control: Sendable {
        package let contract: MeilisearchContracts.API
    }
}

extension Meilisearch.Path.Network {
    public var control: Meilisearch.Path.Network.Control { .init(contract: contract) }
}

extension Meilisearch.Path.Network.Control {
    public func create(origin: Meilisearch.Origin, message: Meilisearch.Message) async throws(Meilisearch.Failure) {
        try await self.contract.network.control.create(MeilisearchContracts.API.Network.Control.Request.Create(origin: origin, message: message))
    }
}
