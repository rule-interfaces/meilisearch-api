import Coder_Macros
public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryCondition: Hashable, Sendable, JSON.Coded {
        @Named("isEmpty")
        public var isEmpty: Bool?
        public var words: String?

        public init(isEmpty: Bool? = nil, words: String? = nil) {
            self.isEmpty = isEmpty
            self.words = words
        }
    }
}
