public import Meilisearch_Types

extension Meilisearch.Path.Workspace {
    public struct Settings: Sendable {
        package let contract: MeilisearchContracts.API
        package let workspaceUid: String
    }
}

extension Meilisearch.Path.Workspace {
    public var settings: Meilisearch.Path.Workspace.Settings { .init(contract: contract, workspaceUid: workspaceUid) }
}

extension Meilisearch.Path.Workspace.Settings {
    public func get() async throws(Meilisearch.Failure) -> Meilisearch.ChatWorkspaceSettings { try await self.contract.chats.settings.get(workspaceUid: self.workspaceUid) }

    public func update(
        source: MeilisearchContracts.API.Chats.Settings.Request.Update.Source? = nil,
        orgId: String? = nil,
        projectId: String? = nil,
        apiVersion: String? = nil,
        deploymentId: String? = nil,
        baseUrl: String? = nil,
        apiKey: String? = nil,
        prompts: MeilisearchContracts.API.Chats.Settings.Request.Update.Prompts? = nil
    ) async throws(Meilisearch.Failure) -> Meilisearch.ChatWorkspaceSettings {
        try await self.contract.chats.settings.update(
            workspaceUid: self.workspaceUid,
            MeilisearchContracts.API.Chats.Settings.Request.Update(
                source: source,
                orgId: orgId,
                projectId: projectId,
                apiVersion: apiVersion,
                deploymentId: deploymentId,
                baseUrl: baseUrl,
                apiKey: apiKey,
                prompts: prompts
            )
        )
    }

    public func delete() async throws(Meilisearch.Failure) -> Meilisearch.ChatWorkspaceSettings { try await self.contract.chats.settings.delete(workspaceUid: self.workspaceUid) }
}
