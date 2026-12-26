public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MatchBounds: Hashable, Sendable, JSON.Coded {
        public var start: Int64
        public var length: Int64
        public var indices: [Int64]?

        public init(start: Int64, length: Int64, indices: [Int64]? = nil) {
            self.start = start
            self.length = length
            self.indices = indices
        }
    }
}
