import Coder_Macros
public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HybridQuery: Hashable, Sendable, JSON.Coded {
        public var embedder: String
        @Named("semanticRatio")
        public var semanticRatio: Double?

        public init(embedder: String, semanticRatio: Double? = nil) {
            self.embedder = embedder
            self.semanticRatio = semanticRatio
        }
    }
}
