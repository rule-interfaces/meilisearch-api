public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionNamedToolChoice: Hashable, Sendable, JSON.Coded {
        public let type: Meilisearch.ChatCompletionNamedToolChoice.TypeValue
        public var function: Meilisearch.FunctionName

        public init(function: Meilisearch.FunctionName) {
            self.function = function
            self.type = .function
        }

        private init(type: Meilisearch.ChatCompletionNamedToolChoice.TypeValue, function: Meilisearch.FunctionName) {
            self.type = type
            self.function = function
        }
    }
}

extension Meilisearch.ChatCompletionNamedToolChoice.TypeValue {
    public var description: String { rawValue }
}

extension Meilisearch.ChatCompletionNamedToolChoice {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case function
    }
}
