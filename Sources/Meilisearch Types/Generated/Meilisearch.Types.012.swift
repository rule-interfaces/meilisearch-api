public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionFunctions: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var parameters: JSON
        public var description: String?

        public init(name: String, parameters: JSON, description: String? = nil) {
            self.name = name
            self.parameters = parameters
            self.description = description
        }
    }
}
