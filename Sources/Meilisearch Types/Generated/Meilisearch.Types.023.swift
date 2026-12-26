public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RuleActions: Hashable, Sendable, JSON.Coded {
        public var pin: [Meilisearch.PinAction]?
        public var scale: [Meilisearch.ScaleAction]?

        public init(pin: [Meilisearch.PinAction]? = nil, scale: [Meilisearch.ScaleAction]? = nil) {
            self.pin = pin
            self.scale = scale
        }
    }
}
