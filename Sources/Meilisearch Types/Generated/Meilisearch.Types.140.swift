import Coder_Macros
public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemoteTask: Hashable, Sendable, JSON.Coded {
        @Named("taskUid")
        public var taskUid: Int64?
        public var error: Meilisearch.ResponseError?

        public init(taskUid: Int64? = nil, error: Meilisearch.ResponseError? = nil) {
            self.taskUid = taskUid
            self.error = error
        }
    }
}
