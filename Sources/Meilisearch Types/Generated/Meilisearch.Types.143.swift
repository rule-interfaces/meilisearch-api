public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputAudio: Hashable, Sendable, JSON.Coded {
        public var data: String
        public var format: Meilisearch.InputAudio.Format

        public init(data: String, format: Meilisearch.InputAudio.Format) {
            self.data = data
            self.format = format
        }
    }
}

extension Meilisearch.InputAudio.Format {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "wav": .wav
            case "mp3": .mp3
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .wav: "wav"
        case .mp3: "mp3"
        case .other(let value): value
        }
    }
}

extension Meilisearch.InputAudio {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case wav
        case mp3
        case other(String)
    }
}
