public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1PodCondition: Hashable, Sendable, JSON.Coded {
        public var status: String
        public var type: String
        @Named("lastProbeTime")
        public var lastProbeTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("lastTransitionTime")
        public var lastTransitionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var message: String?
        @Named("observedGeneration")
        public var observedGeneration: Int64?
        public var reason: String?

        public init(
            status: String,
            type: String,
            lastProbeTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastTransitionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            message: String? = nil,
            observedGeneration: Int64? = nil,
            reason: String? = nil
        ) {
            self.status = status
            self.type = type
            self.lastProbeTime = lastProbeTime
            self.lastTransitionTime = lastTransitionTime
            self.message = message
            self.observedGeneration = observedGeneration
            self.reason = reason
        }
    }
}
