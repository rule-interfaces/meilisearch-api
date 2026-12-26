import Coder_Macros
public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MinWordSizeTyposSetting: Hashable, Sendable, JSON.Coded {
        @Named("oneTypo")
        public var oneTypo: Int64?
        @Named("twoTypos")
        public var twoTypos: Int64?

        public init(oneTypo: Int64? = nil, twoTypos: Int64? = nil) {
            self.oneTypo = oneTypo
            self.twoTypos = twoTypos
        }
    }
}
