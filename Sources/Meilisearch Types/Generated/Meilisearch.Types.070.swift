public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RenderResult: Hashable, Sendable, JSON.Coded {
        public var template: JSON
        public var rendered: JSON?

        public init(template: JSON, rendered: JSON? = nil) {
            self.template = template
            self.rendered = rendered
        }
    }
}
