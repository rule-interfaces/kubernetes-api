public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StorageV1StorageHealthCondition: Hashable, Sendable, JSON.Coded {
        public var reason: String
        public var status: String
        @Named("accessMode")
        public var accessMode: String?
        @Named("lastTransitionTime")
        public var lastTransitionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var message: String?
        @Named("volumeMode")
        public var volumeMode: String?

        public init(
            reason: String,
            status: String,
            accessMode: String? = nil,
            lastTransitionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            message: String? = nil,
            volumeMode: String? = nil
        ) {
            self.reason = reason
            self.status = status
            self.accessMode = accessMode
            self.lastTransitionTime = lastTransitionTime
            self.message = message
            self.volumeMode = volumeMode
        }
    }
}
