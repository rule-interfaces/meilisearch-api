public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeCondition: Hashable, Sendable, JSON.Coded {
        public var start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.start = start
            self.end = end
        }
    }
}
