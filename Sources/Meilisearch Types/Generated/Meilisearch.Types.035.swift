public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DistributionShift: Hashable, Sendable, JSON.Coded {
        public var currentMean: Double
        public var currentSigma: Double

        public init(currentMean: Double, currentSigma: Double) {
            self.currentMean = currentMean
            self.currentSigma = currentSigma
        }
    }
}
