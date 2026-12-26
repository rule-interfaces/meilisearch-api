public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldLocalizedConfig: Hashable, Sendable, JSON.Coded {
        public var locales: [String]

        public init(locales: [String]) {
            self.locales = locales
        }
    }
}
