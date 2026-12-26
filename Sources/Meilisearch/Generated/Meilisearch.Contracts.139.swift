public import Byte
public import Meilisearch_Types

extension Meilisearch.Path.Task {
    public struct Documents: Sendable {
        package let contract: MeilisearchContracts.API
        package let taskId: Int64
    }
}

extension Meilisearch.Path.Task {
    public var documents: Meilisearch.Path.Task.Documents { .init(contract: contract, taskId: taskId) }
}

extension Meilisearch.Path.Task.Documents {
    public func get() async throws(Meilisearch.Failure) -> [Byte] { try await self.contract.tasks.documents.get(taskId: self.taskId) }
}
