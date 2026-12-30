public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StorageV1VolumeError: Hashable, Sendable, JSON.Coded {
        @Named("errorCode")
        public var errorCode: Int32?
        public var message: String?
        public var time: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(errorCode: Int32? = nil, message: String? = nil, time: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.errorCode = errorCode
            self.message = message
            self.time = time
        }
    }
}
