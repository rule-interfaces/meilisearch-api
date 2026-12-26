public import JSON
public import JSON_Macros

extension Meilisearch {
    public enum ChatCompletionRequestUserMessageContentPart: Hashable, Sendable, JSON.Coded {
        indirect case text(Meilisearch.ChatCompletionRequestUserMessageContentPart.Text)
        indirect case imageUrl(Meilisearch.ChatCompletionRequestUserMessageContentPart.ImageUrl)
        indirect case inputAudio(Meilisearch.ChatCompletionRequestUserMessageContentPart.InputAudio)
        case other(JSON)
    }
}

extension Meilisearch.ChatCompletionRequestUserMessageContentPart.Text.TypeValue {
    public var description: String { rawValue }
}

extension Meilisearch.ChatCompletionRequestUserMessageContentPart.Text {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}

extension Meilisearch.ChatCompletionRequestUserMessageContentPart.ImageUrl.TypeValue {
    public var description: String { rawValue }
}

extension Meilisearch.ChatCompletionRequestUserMessageContentPart.ImageUrl {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case imageUrl = "image_url"
    }
}

extension Meilisearch.ChatCompletionRequestUserMessageContentPart.InputAudio.TypeValue {
    public var description: String { rawValue }
}

extension Meilisearch.ChatCompletionRequestUserMessageContentPart.InputAudio {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputAudio = "input_audio"
    }
}

extension Meilisearch.ChatCompletionRequestUserMessageContentPart {
    public static var coder: Meilisearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("text") { return .text(try Meilisearch.ChatCompletionRequestUserMessageContentPart.Text.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("image_url") { return .imageUrl(try Meilisearch.ChatCompletionRequestUserMessageContentPart.ImageUrl.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_audio") { return .inputAudio(try Meilisearch.ChatCompletionRequestUserMessageContentPart.InputAudio.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try Meilisearch.ChatCompletionRequestUserMessageContentPart.Text.coder.json(value)
                case .imageUrl(let value): try Meilisearch.ChatCompletionRequestUserMessageContentPart.ImageUrl.coder.json(value)
                case .inputAudio(let value): try Meilisearch.ChatCompletionRequestUserMessageContentPart.InputAudio.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Meilisearch.ChatCompletionRequestUserMessageContentPart {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Text: Hashable, Sendable, JSON.Coded {
        public var text: String
        public let type: Meilisearch.ChatCompletionRequestUserMessageContentPart.Text.TypeValue

        public init(text: String) {
            self.text = text
            self.type = .text
        }

        private init(text: String, type: Meilisearch.ChatCompletionRequestUserMessageContentPart.Text.TypeValue) {
            self.text = text
            self.type = type
        }
    }
}

extension Meilisearch.ChatCompletionRequestUserMessageContentPart {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageUrl: Hashable, Sendable, JSON.Coded {
        public var imageUrl: Meilisearch.ImageUrl
        public let type: Meilisearch.ChatCompletionRequestUserMessageContentPart.ImageUrl.TypeValue

        public init(imageUrl: Meilisearch.ImageUrl) {
            self.imageUrl = imageUrl
            self.type = .imageUrl
        }

        private init(imageUrl: Meilisearch.ImageUrl, type: Meilisearch.ChatCompletionRequestUserMessageContentPart.ImageUrl.TypeValue) {
            self.imageUrl = imageUrl
            self.type = type
        }
    }
}

extension Meilisearch.ChatCompletionRequestUserMessageContentPart {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputAudio: Hashable, Sendable, JSON.Coded {
        public var inputAudio: Meilisearch.InputAudio
        public let type: Meilisearch.ChatCompletionRequestUserMessageContentPart.InputAudio.TypeValue

        public init(inputAudio: Meilisearch.InputAudio) {
            self.inputAudio = inputAudio
            self.type = .inputAudio
        }

        private init(inputAudio: Meilisearch.InputAudio, type: Meilisearch.ChatCompletionRequestUserMessageContentPart.InputAudio.TypeValue) {
            self.inputAudio = inputAudio
            self.type = type
        }
    }
}
