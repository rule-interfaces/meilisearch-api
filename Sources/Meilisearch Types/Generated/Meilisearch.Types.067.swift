import Coder_Macros
public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Shard: Hashable, Sendable, JSON.Coded {
        public var remotes: [String]?
        @Named("addRemotes")
        public var addRemotes: [String]?
        @Named("removeRemotes")
        public var removeRemotes: [String]?

        public init(remotes: [String]? = nil, addRemotes: [String]? = nil, removeRemotes: [String]? = nil) {
            self.remotes = remotes
            self.addRemotes = addRemotes
            self.removeRemotes = removeRemotes
        }
    }
}
