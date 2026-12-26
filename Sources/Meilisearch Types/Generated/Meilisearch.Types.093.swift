public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompletionUsage: Hashable, Sendable, JSON.Coded {
        public var promptTokens: Int64
        public var completionTokens: Int64
        public var totalTokens: Int64
        public var promptTokensDetails: Meilisearch.PromptTokensDetails?
        public var completionTokensDetails: Meilisearch.CompletionTokensDetails?

        public init(
            promptTokens: Int64,
            completionTokens: Int64,
            totalTokens: Int64,
            promptTokensDetails: Meilisearch.PromptTokensDetails? = nil,
            completionTokensDetails: Meilisearch.CompletionTokensDetails? = nil
        ) {
            self.promptTokens = promptTokens
            self.completionTokens = completionTokens
            self.totalTokens = totalTokens
            self.promptTokensDetails = promptTokensDetails
            self.completionTokensDetails = completionTokensDetails
        }
    }
}
