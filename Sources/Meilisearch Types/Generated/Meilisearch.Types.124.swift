import Coder_Macros
public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProgressStepView: Hashable, Sendable, JSON.Coded {
        @Named("currentStep")
        public var currentStep: String
        public var finished: Int64
        public var total: Int64

        public init(currentStep: String, finished: Int64, total: Int64) {
            self.currentStep = currentStep
            self.finished = finished
            self.total = total
        }
    }
}
