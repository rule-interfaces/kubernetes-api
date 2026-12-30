public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1VolumeHealthStatus: Hashable, Sendable, JSON.Coded {
        @Named("healthConditions")
        public var healthConditions: [Kubernetes.CoreV1VolumeHealthCondition]?
        @Named("lastTransitionTime")
        public var lastTransitionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(healthConditions: [Kubernetes.CoreV1VolumeHealthCondition]? = nil, lastTransitionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.healthConditions = healthConditions
            self.lastTransitionTime = lastTransitionTime
        }
    }
}
