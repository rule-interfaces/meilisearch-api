public import HTTP
public import HTTP_Router_Reply
public import Meilisearch_Types

extension Meilisearch.Path {
    public struct Network: Sendable {
        package let contract: MeilisearchContracts.API
    }
}

extension Meilisearch.Path {
    public var network: Meilisearch.Path.Network { .init(contract: contract) }
}

extension Meilisearch.Path.Network {
    public func get() async throws(Meilisearch.Failure) -> Meilisearch.Network { try await self.contract.network.get() }

    public func update(
        remotes: [String: Meilisearch.Remote]? = nil,
        shards: [String: Meilisearch.Shard]? = nil,
        previousShards: [String: Meilisearch.Shard]? = nil,
        self _self: String? = nil,
        leader: String? = nil,
        previousRemotes: [String: Meilisearch.Remote]? = nil
    ) async throws(Meilisearch.Failure) -> MeilisearchContracts.API.Network.Reply.UpdateReply {
        try await self.contract.network.update(
            MeilisearchContracts.API.Network.Request.Update(remotes: remotes, shards: shards, previousShards: previousShards, self: _self, leader: leader, previousRemotes: previousRemotes)
        ).body
    }

    public func updateReply(
        remotes: [String: Meilisearch.Remote]? = nil,
        shards: [String: Meilisearch.Shard]? = nil,
        previousShards: [String: Meilisearch.Shard]? = nil,
        self _self: String? = nil,
        leader: String? = nil,
        previousRemotes: [String: Meilisearch.Remote]? = nil
    ) async throws(Meilisearch.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, MeilisearchContracts.API.Network.Reply.UpdateReply> {
        try await self.contract.network.update(
            MeilisearchContracts.API.Network.Request.Update(remotes: remotes, shards: shards, previousShards: previousShards, self: _self, leader: leader, previousRemotes: previousRemotes)
        )
    }
}
