public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchView: Hashable, Sendable, JSON.Coded {
        public var uid: Int64
        public var details: JSON
        public var stats: Meilisearch.BatchStatsView
        public var progress: Meilisearch.ProgressView?
        public var duration: String?
        @Named("startedAt")
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("finishedAt")
        public var finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("batchStrategy")
        public var batchStrategy: String?

        public init(
            uid: Int64,
            details: JSON,
            stats: Meilisearch.BatchStatsView,
            progress: Meilisearch.ProgressView? = nil,
            duration: String? = nil,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            batchStrategy: String? = nil
        ) {
            self.uid = uid
            self.details = details
            self.stats = stats
            self.progress = progress
            self.duration = duration
            self.startedAt = startedAt
            self.finishedAt = finishedAt
            self.batchStrategy = batchStrategy
        }
    }
}
