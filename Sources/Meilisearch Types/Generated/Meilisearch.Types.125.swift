import Coder_Macros
public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmbedderStatsView: Hashable, Sendable, JSON.Coded {
        public var total: Int64
        public var failed: Int64
        @Named("lastError")
        public var lastError: String?

        public init(total: Int64, failed: Int64, lastError: String? = nil) {
            self.total = total
            self.failed = failed
            self.lastError = lastError
        }
    }
}
