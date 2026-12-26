public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndexView: Hashable, Sendable, JSON.Coded {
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
