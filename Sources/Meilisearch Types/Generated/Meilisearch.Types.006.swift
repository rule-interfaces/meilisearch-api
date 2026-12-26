public import JSON
public import JSON_Macros

extension Meilisearch {
    public enum ResponseFormat: Hashable, Sendable, JSON.Coded {
        indirect case text(Meilisearch.ResponseFormat.Text)
        indirect case jsonObject(Meilisearch.ResponseFormat.JsonObject)
        indirect case jsonSchema(Meilisearch.ResponseFormat.JsonSchema)
        case other(JSON)
    }
}

extension Meilisearch.ResponseFormat.Text.TypeValue {
    public var description: String { rawValue }
}

extension Meilisearch.ResponseFormat.Text {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}

extension Meilisearch.ResponseFormat.JsonObject.TypeValue {
    public var description: String { rawValue }
}

extension Meilisearch.ResponseFormat.JsonObject {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jsonObject = "json_object"
    }
}

extension Meilisearch.ResponseFormat.JsonSchema.TypeValue {
    public var description: String { rawValue }
}

extension Meilisearch.ResponseFormat.JsonSchema {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jsonSchema = "json_schema"
    }
}

extension Meilisearch.ResponseFormat {
    public static var coder: Meilisearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("json_schema") { return .jsonSchema(try Meilisearch.ResponseFormat.JsonSchema.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("text") { return .text(try Meilisearch.ResponseFormat.Text.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("json_object") { return .jsonObject(try Meilisearch.ResponseFormat.JsonObject.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try Meilisearch.ResponseFormat.Text.coder.json(value)
                case .jsonObject(let value): try Meilisearch.ResponseFormat.JsonObject.coder.json(value)
                case .jsonSchema(let value): try Meilisearch.ResponseFormat.JsonSchema.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Meilisearch.ResponseFormat {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Text: Hashable, Sendable, JSON.Coded {
        public let type: Meilisearch.ResponseFormat.Text.TypeValue

        public init() {
            self.type = .text
        }

        private init(type: Meilisearch.ResponseFormat.Text.TypeValue) {
            self.type = type
        }
    }
}

extension Meilisearch.ResponseFormat {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JsonObject: Hashable, Sendable, JSON.Coded {
        public let type: Meilisearch.ResponseFormat.JsonObject.TypeValue

        public init() {
            self.type = .jsonObject
        }

        private init(type: Meilisearch.ResponseFormat.JsonObject.TypeValue) {
            self.type = type
        }
    }
}

extension Meilisearch.ResponseFormat {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JsonSchema: Hashable, Sendable, JSON.Coded {
        public var jsonSchema: Meilisearch.ResponseFormatJsonSchema
        public let type: Meilisearch.ResponseFormat.JsonSchema.TypeValue

        public init(jsonSchema: Meilisearch.ResponseFormatJsonSchema) {
            self.jsonSchema = jsonSchema
            self.type = .jsonSchema
        }

        private init(jsonSchema: Meilisearch.ResponseFormatJsonSchema, type: Meilisearch.ResponseFormat.JsonSchema.TypeValue) {
            self.jsonSchema = jsonSchema
            self.type = type
        }
    }
}
