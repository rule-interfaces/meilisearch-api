public import JSON
public import JSON_Macros

extension Meilisearch {
    public enum ChatCompletionRequestMessage: Hashable, Sendable, JSON.Coded {
        indirect case developer(Meilisearch.ChatCompletionRequestMessage.Developer)
        indirect case system(Meilisearch.ChatCompletionRequestMessage.System)
        indirect case user(Meilisearch.ChatCompletionRequestMessage.User)
        indirect case assistant(Meilisearch.ChatCompletionRequestMessage.Assistant)
        indirect case tool(Meilisearch.ChatCompletionRequestMessage.Tool)
        indirect case function(Meilisearch.ChatCompletionRequestMessage.Function)
        case other(JSON)
    }
}

extension Meilisearch.ChatCompletionRequestMessage.Developer.Role {
    public var description: String { rawValue }
}

extension Meilisearch.ChatCompletionRequestMessage.Developer {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case developer
    }
}

extension Meilisearch.ChatCompletionRequestMessage.System.Role {
    public var description: String { rawValue }
}

extension Meilisearch.ChatCompletionRequestMessage.System {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case system
    }
}

extension Meilisearch.ChatCompletionRequestMessage.User.Role {
    public var description: String { rawValue }
}

extension Meilisearch.ChatCompletionRequestMessage.User {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Meilisearch.ChatCompletionRequestMessage.Assistant.Role {
    public var description: String { rawValue }
}

extension Meilisearch.ChatCompletionRequestMessage.Assistant {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case assistant
    }
}

extension Meilisearch.ChatCompletionRequestMessage.Tool.Role {
    public var description: String { rawValue }
}

extension Meilisearch.ChatCompletionRequestMessage.Tool {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tool
    }
}

extension Meilisearch.ChatCompletionRequestMessage.Function.Role {
    public var description: String { rawValue }
}

extension Meilisearch.ChatCompletionRequestMessage.Function {
    public enum Role: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case function
    }
}

extension Meilisearch.ChatCompletionRequestMessage {
    public static var coder: Meilisearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["role"] == .string("tool") { return .tool(try Meilisearch.ChatCompletionRequestMessage.Tool.coder.parse(json: json)) }
                if json.isObject && json["role"] == .string("developer") { return .developer(try Meilisearch.ChatCompletionRequestMessage.Developer.coder.parse(json: json)) }
                if json.isObject && json["role"] == .string("system") { return .system(try Meilisearch.ChatCompletionRequestMessage.System.coder.parse(json: json)) }
                if json.isObject && json["role"] == .string("user") { return .user(try Meilisearch.ChatCompletionRequestMessage.User.coder.parse(json: json)) }
                if json.isObject && json["role"] == .string("function") { return .function(try Meilisearch.ChatCompletionRequestMessage.Function.coder.parse(json: json)) }
                if json.isObject && json["role"] == .string("assistant") { return .assistant(try Meilisearch.ChatCompletionRequestMessage.Assistant.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .developer(let value): try Meilisearch.ChatCompletionRequestMessage.Developer.coder.json(value)
                case .system(let value): try Meilisearch.ChatCompletionRequestMessage.System.coder.json(value)
                case .user(let value): try Meilisearch.ChatCompletionRequestMessage.User.coder.json(value)
                case .assistant(let value): try Meilisearch.ChatCompletionRequestMessage.Assistant.coder.json(value)
                case .tool(let value): try Meilisearch.ChatCompletionRequestMessage.Tool.coder.json(value)
                case .function(let value): try Meilisearch.ChatCompletionRequestMessage.Function.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Meilisearch.ChatCompletionRequestMessage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Developer: Hashable, Sendable, JSON.Coded {
        public var content: Meilisearch.ChatCompletionRequestDeveloperMessageContent
        public let role: Meilisearch.ChatCompletionRequestMessage.Developer.Role
        public var name: String?

        public init(content: Meilisearch.ChatCompletionRequestDeveloperMessageContent, name: String? = nil) {
            self.content = content
            self.name = name
            self.role = .developer
        }

        private init(content: Meilisearch.ChatCompletionRequestDeveloperMessageContent, role: Meilisearch.ChatCompletionRequestMessage.Developer.Role, name: String?) {
            self.content = content
            self.role = role
            self.name = name
        }
    }
}

extension Meilisearch.ChatCompletionRequestMessage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct System: Hashable, Sendable, JSON.Coded {
        public var content: Meilisearch.ChatCompletionRequestSystemMessageContent
        public let role: Meilisearch.ChatCompletionRequestMessage.System.Role
        public var name: String?

        public init(content: Meilisearch.ChatCompletionRequestSystemMessageContent, name: String? = nil) {
            self.content = content
            self.name = name
            self.role = .system
        }

        private init(content: Meilisearch.ChatCompletionRequestSystemMessageContent, role: Meilisearch.ChatCompletionRequestMessage.System.Role, name: String?) {
            self.content = content
            self.role = role
            self.name = name
        }
    }
}

extension Meilisearch.ChatCompletionRequestMessage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var content: Meilisearch.ChatCompletionRequestUserMessageContent
        public let role: Meilisearch.ChatCompletionRequestMessage.User.Role
        public var name: String?

        public init(content: Meilisearch.ChatCompletionRequestUserMessageContent, name: String? = nil) {
            self.content = content
            self.name = name
            self.role = .user
        }

        private init(content: Meilisearch.ChatCompletionRequestUserMessageContent, role: Meilisearch.ChatCompletionRequestMessage.User.Role, name: String?) {
            self.content = content
            self.role = role
            self.name = name
        }
    }
}

extension Meilisearch.ChatCompletionRequestMessage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Assistant: Hashable, Sendable, JSON.Coded {
        public let role: Meilisearch.ChatCompletionRequestMessage.Assistant.Role
        public var content: Meilisearch.ChatCompletionRequestAssistantMessageContent?
        public var refusal: String?
        public var name: String?
        public var audio: Meilisearch.ChatCompletionRequestAssistantMessageAudio?
        public var toolCalls: [Meilisearch.ChatCompletionMessageToolCall]?
        public var functionCall: Meilisearch.FunctionCall?

        public init(
            content: Meilisearch.ChatCompletionRequestAssistantMessageContent? = nil,
            refusal: String? = nil,
            name: String? = nil,
            audio: Meilisearch.ChatCompletionRequestAssistantMessageAudio? = nil,
            toolCalls: [Meilisearch.ChatCompletionMessageToolCall]? = nil,
            functionCall: Meilisearch.FunctionCall? = nil
        ) {
            self.content = content
            self.refusal = refusal
            self.name = name
            self.audio = audio
            self.toolCalls = toolCalls
            self.functionCall = functionCall
            self.role = .assistant
        }

        private init(
            role: Meilisearch.ChatCompletionRequestMessage.Assistant.Role,
            content: Meilisearch.ChatCompletionRequestAssistantMessageContent?,
            refusal: String?,
            name: String?,
            audio: Meilisearch.ChatCompletionRequestAssistantMessageAudio?,
            toolCalls: [Meilisearch.ChatCompletionMessageToolCall]?,
            functionCall: Meilisearch.FunctionCall?
        ) {
            self.role = role
            self.content = content
            self.refusal = refusal
            self.name = name
            self.audio = audio
            self.toolCalls = toolCalls
            self.functionCall = functionCall
        }
    }
}

extension Meilisearch.ChatCompletionRequestMessage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tool: Hashable, Sendable, JSON.Coded {
        public var content: Meilisearch.ChatCompletionRequestToolMessageContent
        public var toolCallId: String
        public let role: Meilisearch.ChatCompletionRequestMessage.Tool.Role

        public init(content: Meilisearch.ChatCompletionRequestToolMessageContent, toolCallId: String) {
            self.content = content
            self.toolCallId = toolCallId
            self.role = .tool
        }

        private init(content: Meilisearch.ChatCompletionRequestToolMessageContent, toolCallId: String, role: Meilisearch.ChatCompletionRequestMessage.Tool.Role) {
            self.content = content
            self.toolCallId = toolCallId
            self.role = role
        }
    }
}

extension Meilisearch.ChatCompletionRequestMessage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Function: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let role: Meilisearch.ChatCompletionRequestMessage.Function.Role
        public var content: String?

        public init(name: String, content: String? = nil) {
            self.name = name
            self.content = content
            self.role = .function
        }

        private init(name: String, role: Meilisearch.ChatCompletionRequestMessage.Function.Role, content: String?) {
            self.name = name
            self.role = role
            self.content = content
        }
    }
}
