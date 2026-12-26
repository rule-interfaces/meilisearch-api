public import Byte
public import Meilisearch_Types

extension Meilisearch.Path.Logs {
    public struct Stream: Sendable {
        package let contract: MeilisearchContracts.API
    }
}

extension Meilisearch.Path.Logs {
    public var stream: Meilisearch.Path.Logs.Stream { .init(contract: contract) }
}

extension Meilisearch.Path.Logs.Stream {
    public func create(target: String? = nil, mode: MeilisearchContracts.API.Logs.Stream.Request.Create.Mode? = nil, profileMemory: Bool? = nil) async throws(Meilisearch.Failure) -> [Byte] {
        try await self.contract.logs.stream.create(MeilisearchContracts.API.Logs.Stream.Request.Create(target: target, mode: mode, profileMemory: profileMemory))
    }

    public func delete() async throws(Meilisearch.Failure) { try await self.contract.logs.stream.delete() }
}
