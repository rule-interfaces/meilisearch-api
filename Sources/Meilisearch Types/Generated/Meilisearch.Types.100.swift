import Coder_Macros
public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PinAction: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var position: Int64
        @Named("indexUid")
        public var indexUid: String?

        public init(id: String, position: Int64, indexUid: String? = nil) {
            self.id = id
            self.position = position
            self.indexUid = indexUid
        }
    }
}
