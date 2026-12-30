public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetaV1Condition: Hashable, Sendable, JSON.Coded {
        @Named("lastTransitionTime")
        public var lastTransitionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var reason: String
        public var status: String
        public var type: String
        public var message: String?
        @Named("observedGeneration")
        public var observedGeneration: Int64?

        public init(lastTransitionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, reason: String, status: String, type: String, message: String? = nil, observedGeneration: Int64? = nil) {
            self.lastTransitionTime = lastTransitionTime
            self.reason = reason
            self.status = status
            self.type = type
            self.message = message
            self.observedGeneration = observedGeneration
        }
    }
}
