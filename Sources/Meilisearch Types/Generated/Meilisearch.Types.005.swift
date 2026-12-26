public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionAudio: Hashable, Sendable, JSON.Coded {
        public var voice: Meilisearch.ChatCompletionAudio.Voice
        public var format: Meilisearch.ChatCompletionAudio.Format

        public init(voice: Meilisearch.ChatCompletionAudio.Voice, format: Meilisearch.ChatCompletionAudio.Format) {
            self.voice = voice
            self.format = format
        }
    }
}

extension Meilisearch.ChatCompletionAudio.Voice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "alloy": .alloy
            case "ash": .ash
            case "ballad": .ballad
            case "coral": .coral
            case "echo": .echo
            case "sage": .sage
            case "shimmer": .shimmer
            case "verse": .verse
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .alloy: "alloy"
        case .ash: "ash"
        case .ballad: "ballad"
        case .coral: "coral"
        case .echo: "echo"
        case .sage: "sage"
        case .shimmer: "shimmer"
        case .verse: "verse"
        case .other(let value): value
        }
    }
}

extension Meilisearch.ChatCompletionAudio.Format {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "wav": .wav
            case "mp3": .mp3
            case "flac": .flac
            case "opus": .opus
            case "pcm16": .pcm16
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .wav: "wav"
        case .mp3: "mp3"
        case .flac: "flac"
        case .opus: "opus"
        case .pcm16: "pcm16"
        case .other(let value): value
        }
    }
}

extension Meilisearch.ChatCompletionAudio {
    public enum Voice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case alloy
        case ash
        case ballad
        case coral
        case echo
        case sage
        case shimmer
        case verse
        case other(String)
    }
}

extension Meilisearch.ChatCompletionAudio {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case wav
        case mp3
        case flac
        case opus
        case pcm16
        case other(String)
    }
}
