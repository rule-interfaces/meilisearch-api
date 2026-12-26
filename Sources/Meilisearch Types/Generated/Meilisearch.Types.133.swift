import Coder_Macros
public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionOutcomes: Hashable, Sendable, JSON.Coded {
        @Named("satisfiesActiveCondition")
        public var satisfiesActiveCondition: Bool
        @Named("satisfiesTimeCondition")
        public var satisfiesTimeCondition: Meilisearch.ConditionOutcomes.SatisfiesTimeCondition?
        @Named("satisfiesQueryEmptyCondition")
        public var satisfiesQueryEmptyCondition: Meilisearch.ConditionOutcomes.SatisfiesQueryEmptyCondition?
        @Named("satisfiesQueryWordsCondition")
        public var satisfiesQueryWordsCondition: Meilisearch.QueryWordsConditionOutcome?
        @Named("satisfiesFilterCondition")
        public var satisfiesFilterCondition: Meilisearch.FilterConditionOutcome?

        public init(
            satisfiesActiveCondition: Bool,
            satisfiesTimeCondition: Meilisearch.ConditionOutcomes.SatisfiesTimeCondition? = nil,
            satisfiesQueryEmptyCondition: Meilisearch.ConditionOutcomes.SatisfiesQueryEmptyCondition? = nil,
            satisfiesQueryWordsCondition: Meilisearch.QueryWordsConditionOutcome? = nil,
            satisfiesFilterCondition: Meilisearch.FilterConditionOutcome? = nil
        ) {
            self.satisfiesActiveCondition = satisfiesActiveCondition
            self.satisfiesTimeCondition = satisfiesTimeCondition
            self.satisfiesQueryEmptyCondition = satisfiesQueryEmptyCondition
            self.satisfiesQueryWordsCondition = satisfiesQueryWordsCondition
            self.satisfiesFilterCondition = satisfiesFilterCondition
        }
    }
}

extension Meilisearch.ConditionOutcomes.SatisfiesTimeCondition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "satisfied": .satisfied
            case "noConstraint": .noConstraint
            case "tooEarly": .tooEarly
            case "tooLate": .tooLate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .satisfied: "satisfied"
        case .noConstraint: "noConstraint"
        case .tooEarly: "tooEarly"
        case .tooLate: "tooLate"
        case .other(let value): value
        }
    }
}

extension Meilisearch.ConditionOutcomes.SatisfiesQueryEmptyCondition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "satisfied": .satisfied
            case "noConstraint": .noConstraint
            case "queryNotEmpty": .queryNotEmpty
            case "queryEmpty": .queryEmpty
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .satisfied: "satisfied"
        case .noConstraint: "noConstraint"
        case .queryNotEmpty: "queryNotEmpty"
        case .queryEmpty: "queryEmpty"
        case .other(let value): value
        }
    }
}

extension Meilisearch.ConditionOutcomes {
    public enum SatisfiesTimeCondition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case satisfied
        case noConstraint
        case tooEarly
        case tooLate
        case other(String)
    }
}

extension Meilisearch.ConditionOutcomes {
    public enum SatisfiesQueryEmptyCondition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case satisfied
        case noConstraint
        case queryNotEmpty
        case queryEmpty
        case other(String)
    }
}
