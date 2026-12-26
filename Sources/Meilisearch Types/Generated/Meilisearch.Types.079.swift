public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProgressView: Hashable, Sendable, JSON.Coded {
        public var steps: [Meilisearch.ProgressStepView]
        public var percentage: Double

        public init(steps: [Meilisearch.ProgressStepView], percentage: Double) {
            self.steps = steps
            self.percentage = percentage
        }
    }
}
