public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionTool: Hashable, Sendable, JSON.Coded {
        public let type: Meilisearch.ChatCompletionTool.TypeValue
        public var function: Meilisearch.FunctionObject

        public init(function: Meilisearch.FunctionObject) {
            self.function = function
            self.type = .function
        }

        private init(type: Meilisearch.ChatCompletionTool.TypeValue, function: Meilisearch.FunctionObject) {
            self.type = type
            self.function = function
        }
    }
}

extension Meilisearch.ChatCompletionTool.TypeValue {
    public var description: String { rawValue }
}

extension Meilisearch.ChatCompletionTool {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case function
    }
}
