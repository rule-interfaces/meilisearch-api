public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionChunkToolCall: Hashable, Sendable, JSON.Coded {
        public var index: Int64
        public var id: String?
        public var type: String?
        public var function: Meilisearch.ChatCompletionChunkFunction?

        public init(index: Int64, id: String? = nil, type: String? = nil, function: Meilisearch.ChatCompletionChunkFunction? = nil) {
            self.index = index
            self.id = id
            self.type = type
            self.function = function
        }
    }
}
