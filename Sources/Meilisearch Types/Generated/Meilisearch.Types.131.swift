public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionChunkDelta: Hashable, Sendable, JSON.Coded {
        public var role: String?
        public var content: String?
        public var refusal: String?
        public var toolCalls: [Meilisearch.ChatCompletionChunkToolCall]?

        public init(role: String? = nil, content: String? = nil, refusal: String? = nil, toolCalls: [Meilisearch.ChatCompletionChunkToolCall]? = nil) {
            self.role = role
            self.content = content
            self.refusal = refusal
            self.toolCalls = toolCalls
        }
    }
}
