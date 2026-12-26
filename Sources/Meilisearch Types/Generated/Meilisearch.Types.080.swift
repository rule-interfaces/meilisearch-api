import Coder_Macros
public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchStatsView: Hashable, Sendable, JSON.Coded {
        @Named("totalNbTasks")
        public var totalNbTasks: Int64
        public var status: [String: Int64]
        public var types: [String: Int64]
        @Named("indexUids")
        public var indexUids: [String: Int64]
        @Named("progressTrace")
        public var progressTrace: JSON?
        @Named("writeChannelCongestion")
        public var writeChannelCongestion: JSON?
        @Named("internalDatabaseSizes")
        public var internalDatabaseSizes: JSON?
        @Named("embedderRequests")
        public var embedderRequests: Meilisearch.EmbedderStatsView?

        public init(
            totalNbTasks: Int64,
            status: [String: Int64],
            types: [String: Int64],
            indexUids: [String: Int64],
            progressTrace: JSON? = nil,
            writeChannelCongestion: JSON? = nil,
            internalDatabaseSizes: JSON? = nil,
            embedderRequests: Meilisearch.EmbedderStatsView? = nil
        ) {
            self.totalNbTasks = totalNbTasks
            self.status = status
            self.types = types
            self.indexUids = indexUids
            self.progressTrace = progressTrace
            self.writeChannelCongestion = writeChannelCongestion
            self.internalDatabaseSizes = internalDatabaseSizes
            self.embedderRequests = embedderRequests
        }
    }
}
