public import Coder
import Coder_Macros
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Meilisearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Origin: Hashable, Sendable, JSON.Coded {
        @Named("remoteName")
        public var remoteName: String
        @Named("taskUid")
        public var taskUid: Int64
        @Named("networkVersion")
        public var networkVersion: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(remoteName: String, taskUid: Int64, networkVersion: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.remoteName = remoteName
            self.taskUid = taskUid
            self.networkVersion = networkVersion
        }
    }
}
