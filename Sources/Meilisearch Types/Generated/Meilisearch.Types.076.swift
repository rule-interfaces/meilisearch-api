import Coder_Macros
public import JSON
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VersionResponse: Hashable, Sendable, JSON.Coded {
        @Named("commitSha")
        public var commitSha: String
        @Named("commitDate")
        public var commitDate: String
        @Named("pkgVersion")
        public var pkgVersion: String

        public init(commitSha: String, commitDate: String, pkgVersion: String) {
            self.commitSha = commitSha
            self.commitDate = commitDate
            self.pkgVersion = pkgVersion
        }
    }
}
