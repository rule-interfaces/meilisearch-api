public import HTTP
public import HTTP_Router_Interface
public import Interface

extension MeilisearchContracts.API.Chats {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Chat: Chat.Interface, Sendable {
        public protocol Interface {
            var completions: MeilisearchContracts.API.Chats.Chat.Completions { get }
        }
    }
}

extension MeilisearchContracts.API.Chats.Chat: HTTP.Interface {}
