import Coder_Macros
public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Network: Hashable, Sendable, JSON.Coded {
        public var remotes: [String: Meilisearch.Remote]?
        public var shards: [String: Meilisearch.Shard]?
        @Named("previousShards")
        public var previousShards: [String: Meilisearch.Shard]?
        public var `self`: String?
        public var leader: String?
        @Named("previousRemotes")
        public var previousRemotes: [String: Meilisearch.Remote]?

        public init(
            remotes: [String: Meilisearch.Remote]? = nil,
            shards: [String: Meilisearch.Shard]? = nil,
            previousShards: [String: Meilisearch.Shard]? = nil,
            self _self: String? = nil,
            leader: String? = nil,
            previousRemotes: [String: Meilisearch.Remote]? = nil
        ) {
            self.remotes = remotes
            self.shards = shards
            self.previousShards = previousShards
            self.`self` = _self
            self.leader = leader
            self.previousRemotes = previousRemotes
        }
    }
}
