public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndexPage: Hashable, Sendable, JSON.Coded {
        public var results: [Meilisearch.IndexPage.Results]
        public var offset: Int64
        public var limit: Int64
        public var total: Int64

        public init(results: [Meilisearch.IndexPage.Results], offset: Int64, limit: Int64, total: Int64) {
            self.results = results
            self.offset = offset
            self.limit = limit
            self.total = total
        }
    }
}

extension Meilisearch.IndexPage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Results: Hashable, Sendable, JSON.Coded {
        public var uid: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("primaryKey")
        public var primaryKey: String?

        public init(uid: String, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, primaryKey: String? = nil) {
            self.uid = uid
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.primaryKey = primaryKey
        }
    }
}
