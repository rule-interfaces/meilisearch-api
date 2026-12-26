public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionMessageToolCall: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var function: Meilisearch.FunctionCall
        public var type: String?

        public init(id: String, function: Meilisearch.FunctionCall, type: String? = nil) {
            self.id = id
            self.function = function
            self.type = type
        }
    }
}
