public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionChunkChoice: Hashable, Sendable, JSON.Coded {
        public var index: Int64
        public var delta: Meilisearch.ChatCompletionChunkDelta
        public var finishReason: String?

        public init(index: Int64, delta: Meilisearch.ChatCompletionChunkDelta, finishReason: String? = nil) {
            self.index = index
            self.delta = delta
            self.finishReason = finishReason
        }
    }
}
