public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionChunk: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var created: Int64
        public var model: String
        public var object: String
        public var choices: [Meilisearch.ChatCompletionChunkChoice]
        public var serviceTier: String?
        public var systemFingerprint: String?
        public var usage: Meilisearch.CompletionUsage?

        public init(
            id: String,
            created: Int64,
            model: String,
            object: String,
            choices: [Meilisearch.ChatCompletionChunkChoice],
            serviceTier: String? = nil,
            systemFingerprint: String? = nil,
            usage: Meilisearch.CompletionUsage? = nil
        ) {
            self.id = id
            self.created = created
            self.model = model
            self.object = object
            self.choices = choices
            self.serviceTier = serviceTier
            self.systemFingerprint = systemFingerprint
            self.usage = usage
        }
    }
}
