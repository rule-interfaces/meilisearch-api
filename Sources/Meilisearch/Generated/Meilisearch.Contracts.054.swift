import Coder_Macros
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Meilisearch_Types

extension MeilisearchContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Network: Network.Interface, Sendable {
        public protocol Interface {
            var control: MeilisearchContracts.API.Network.Control { get }
            func get() async throws(Meilisearch.Failure) -> Meilisearch.Network
            func update(
                _ request: MeilisearchContracts.API.Network.Request.Update
            ) async throws(Meilisearch.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, MeilisearchContracts.API.Network.Reply.UpdateReply>
        }
    }
}

extension MeilisearchContracts.API.Network: HTTP.Interface {}

extension MeilisearchContracts.API.Network.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "network"
    }
}

extension MeilisearchContracts.API.Network.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "network"
        HTTP.Body.json(MeilisearchContracts.API.Network.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Cases<MeilisearchContracts.API.Network.Reply.UpdateReply>>, Meilisearch.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), MeilisearchContracts.API.Network.Reply.UpdateReply.coder), or: Meilisearch.Failure.refusal)
    }
}

extension MeilisearchContracts.API.Network {
    public enum Request {}
}

extension MeilisearchContracts.API.Network.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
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

extension MeilisearchContracts.API.Network {
    public enum Reply {}
}

extension MeilisearchContracts.API.Network.Reply {
    public enum UpdateReply: Hashable, Sendable {
        case ok(Meilisearch.Network)
        case accepted(Meilisearch.SummarizedTaskView)
    }
}

extension MeilisearchContracts.API.Network.Reply.UpdateReply {
    static var coder: HTTP.Reply.Cases<MeilisearchContracts.API.Network.Reply.UpdateReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok(try HTTP.Reply.JSON(Meilisearch.Network.coder).parse(&reply))
                case 202: .accepted(try HTTP.Reply.JSON(Meilisearch.SummarizedTaskView.coder).parse(&reply))
                default: throw .malformed
                }
            },
            writing: { (value: MeilisearchContracts.API.Network.Reply.UpdateReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok(let value), 200): try HTTP.Reply.JSON(Meilisearch.Network.coder).serialize(value, into: &reply)
                case (.accepted(let value), 202): try HTTP.Reply.JSON(Meilisearch.SummarizedTaskView.coder).serialize(value, into: &reply)
                default: throw .unprintable
                }
            }
        )
    }
}
