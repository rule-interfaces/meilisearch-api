public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Stats: Hashable, Sendable, JSON.Coded {
        @Named("databaseSize")
        public var databaseSize: Meilisearch.Size
        @Named("usedDatabaseSize")
        public var usedDatabaseSize: Meilisearch.Size
        public var indexes: [String: Meilisearch.IndexStats]
        @Named("lastUpdate")
        public var lastUpdate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(databaseSize: Meilisearch.Size, usedDatabaseSize: Meilisearch.Size, indexes: [String: Meilisearch.IndexStats], lastUpdate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.databaseSize = databaseSize
            self.usedDatabaseSize = usedDatabaseSize
            self.indexes = indexes
            self.lastUpdate = lastUpdate
        }
    }
}
