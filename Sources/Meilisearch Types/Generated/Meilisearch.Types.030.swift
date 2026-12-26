import Coder_Macros
public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Personalize: Hashable, Sendable, JSON.Coded {
        @Named("userContext")
        public var userContext: String

        public init(userContext: String) {
            self.userContext = userContext
        }
    }
}
