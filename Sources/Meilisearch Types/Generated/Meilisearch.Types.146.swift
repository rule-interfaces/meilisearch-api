import Coder_Macros
public import JSON
public import JSON_Macros

extension Meilisearch {
    public enum FilterConditionOutcome: Hashable, Sendable, JSON.Coded {
        indirect case choice(Meilisearch.FilterConditionOutcome.Choice)
        indirect case missingConstraintOnField(Meilisearch.FilterConditionOutcome.MissingConstraintOnField)
        indirect case unmetConstraintOnField(Meilisearch.FilterConditionOutcome.UnmetConstraintOnField)
        indirect case notEnoughFields(Meilisearch.FilterConditionOutcome.NotEnoughFields)
        case other(JSON)
    }
}

extension Meilisearch.FilterConditionOutcome.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "satisfied": .satisfied
            case "noConstraint": .noConstraint
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .satisfied: "satisfied"
        case .noConstraint: "noConstraint"
        case .other(let value): value
        }
    }
}

extension Meilisearch.FilterConditionOutcome.MissingConstraintOnField {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MissingConstraintOnFieldValue: Hashable, Sendable, JSON.Coded {
        public var field: String

        public init(field: String) {
            self.field = field
        }
    }
}

extension Meilisearch.FilterConditionOutcome.UnmetConstraintOnField {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnmetConstraintOnFieldValue: Hashable, Sendable, JSON.Coded {
        public var field: String

        public init(field: String) {
            self.field = field
        }
    }
}

extension Meilisearch.FilterConditionOutcome.NotEnoughFields {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotEnoughFieldsValue: Hashable, Sendable, JSON.Coded {
        @Named("fieldCountInFilter")
        public var fieldCountInFilter: Int64
        @Named("fieldCountInCondition")
        public var fieldCountInCondition: Int64

        public init(fieldCountInFilter: Int64, fieldCountInCondition: Int64) {
            self.fieldCountInFilter = fieldCountInFilter
            self.fieldCountInCondition = fieldCountInCondition
        }
    }
}

extension Meilisearch.FilterConditionOutcome {
    public static var coder: Meilisearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("satisfied"), .string("noConstraint")].contains(json) { return .choice(try Meilisearch.FilterConditionOutcome.Choice.coder.parse(json: json)) }
                if json.isObject && Meilisearch.has(json, ["missingConstraintOnField"]) {
                    return .missingConstraintOnField(try Meilisearch.FilterConditionOutcome.MissingConstraintOnField.coder.parse(json: json))
                }
                if json.isObject && Meilisearch.has(json, ["unmetConstraintOnField"]) {
                    return .unmetConstraintOnField(try Meilisearch.FilterConditionOutcome.UnmetConstraintOnField.coder.parse(json: json))
                }
                if json.isObject && Meilisearch.has(json, ["notEnoughFields"]) { return .notEnoughFields(try Meilisearch.FilterConditionOutcome.NotEnoughFields.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Meilisearch.FilterConditionOutcome.Choice.coder.json(value)
                case .missingConstraintOnField(let value): try Meilisearch.FilterConditionOutcome.MissingConstraintOnField.coder.json(value)
                case .unmetConstraintOnField(let value): try Meilisearch.FilterConditionOutcome.UnmetConstraintOnField.coder.json(value)
                case .notEnoughFields(let value): try Meilisearch.FilterConditionOutcome.NotEnoughFields.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Meilisearch.FilterConditionOutcome {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case satisfied
        case noConstraint
        case other(String)
    }
}

extension Meilisearch.FilterConditionOutcome {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MissingConstraintOnField: Hashable, Sendable, JSON.Coded {
        @Named("missingConstraintOnField")
        public var missingConstraintOnField: Meilisearch.FilterConditionOutcome.MissingConstraintOnField.MissingConstraintOnFieldValue

        public init(missingConstraintOnField: Meilisearch.FilterConditionOutcome.MissingConstraintOnField.MissingConstraintOnFieldValue) {
            self.missingConstraintOnField = missingConstraintOnField
        }
    }
}

extension Meilisearch.FilterConditionOutcome {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UnmetConstraintOnField: Hashable, Sendable, JSON.Coded {
        @Named("unmetConstraintOnField")
        public var unmetConstraintOnField: Meilisearch.FilterConditionOutcome.UnmetConstraintOnField.UnmetConstraintOnFieldValue

        public init(unmetConstraintOnField: Meilisearch.FilterConditionOutcome.UnmetConstraintOnField.UnmetConstraintOnFieldValue) {
            self.unmetConstraintOnField = unmetConstraintOnField
        }
    }
}

extension Meilisearch.FilterConditionOutcome {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotEnoughFields: Hashable, Sendable, JSON.Coded {
        @Named("notEnoughFields")
        public var notEnoughFields: Meilisearch.FilterConditionOutcome.NotEnoughFields.NotEnoughFieldsValue

        public init(notEnoughFields: Meilisearch.FilterConditionOutcome.NotEnoughFields.NotEnoughFieldsValue) {
            self.notEnoughFields = notEnoughFields
        }
    }
}
