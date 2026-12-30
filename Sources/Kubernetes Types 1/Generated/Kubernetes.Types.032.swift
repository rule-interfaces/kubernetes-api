public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1PersistentVolumeStatus: Hashable, Sendable, JSON.Coded {
        @Named("lastPhaseTransitionTime")
        public var lastPhaseTransitionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var message: String?
        public var phase: String?
        public var reason: String?

        public init(lastPhaseTransitionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, message: String? = nil, phase: String? = nil, reason: String? = nil) {
            self.lastPhaseTransitionTime = lastPhaseTransitionTime
            self.message = message
            self.phase = phase
            self.reason = reason
        }
    }
}
