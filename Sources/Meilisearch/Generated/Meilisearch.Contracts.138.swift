public import Meilisearch_Types

extension Meilisearch.Path {
    public struct Task: Sendable {
        package let contract: MeilisearchContracts.API
        package let taskId: Int64
    }
}

extension Meilisearch.Path {
    public func task(_ taskId: Int64) -> Meilisearch.Path.Task { .init(contract: contract, taskId: taskId) }
}

extension Meilisearch.Path.Task {
    public func get() async throws(Meilisearch.Failure) -> Meilisearch.TaskView { try await self.contract.tasks.get(taskId: self.taskId) }
}
