import Coder_Macros
public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScaleAction: Hashable, Sendable, JSON.Coded {
        public var weight: Double
        @Named("indexUid")
        public var indexUid: String?
        public var ids: [String]?
        public var filter: JSON?

        public init(weight: Double, indexUid: String? = nil, ids: [String]? = nil, filter: JSON? = nil) {
            self.weight = weight
            self.indexUid = indexUid
            self.ids = ids
            self.filter = filter
        }
    }
}
