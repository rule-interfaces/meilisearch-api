public import Meilisearch_Types

extension Meilisearch.Path {
    public struct Workspace: Sendable {
        package let contract: MeilisearchContracts.API
        package let workspaceUid: String
    }
}

extension Meilisearch.Path {
    public func workspace(_ workspaceUid: String) -> Meilisearch.Path.Workspace { .init(contract: contract, workspaceUid: workspaceUid) }
}

extension Meilisearch.Path.Workspace {
    public func get() async throws(Meilisearch.Failure) -> Meilisearch.Chat { try await self.contract.chats.get(workspaceUid: self.workspaceUid) }

    public func delete() async throws(Meilisearch.Failure) { try await self.contract.chats.delete(workspaceUid: self.workspaceUid) }
}
