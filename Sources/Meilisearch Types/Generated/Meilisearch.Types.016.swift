public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Chat: Hashable, Sendable, JSON.Coded {
        public var uid: String

        public init(uid: String) {
            self.uid = uid
        }
    }
}
