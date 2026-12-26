public import Meilisearch_Types

extension Meilisearch.Path.Workspace {
    public struct Chat: Sendable {
        package let contract: MeilisearchContracts.API
        package let workspaceUid: String
    }
}

extension Meilisearch.Path.Workspace {
    public var chat: Meilisearch.Path.Workspace.Chat { .init(contract: contract, workspaceUid: workspaceUid) }
}
