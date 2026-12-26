public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Meilisearch_Types

extension MeilisearchContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Chats: Chats.Interface, Sendable {
        public protocol Interface {
            var chat: MeilisearchContracts.API.Chats.Chat { get }
            var settings: MeilisearchContracts.API.Chats.Settings { get }
            func list() async throws(Meilisearch.Failure) -> Meilisearch.Chats
            func get(workspaceUid: String) async throws(Meilisearch.Failure) -> Meilisearch.Chat
            func delete(workspaceUid: String) async throws(Meilisearch.Failure)
        }
    }
}

extension MeilisearchContracts.API.Chats: HTTP.Interface {}

extension MeilisearchContracts.API.Chats.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "chats"
    }
}

extension MeilisearchContracts.API.Chats.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "chats"
        \.workspaceUid
    }
}

extension MeilisearchContracts.API.Chats.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "chats"
        \.workspaceUid
    }
}
