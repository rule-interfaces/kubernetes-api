public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoscalingV1HorizontalPodAutoscalerStatus: Hashable, Sendable, JSON.Coded {
        @Named("currentCPUUtilizationPercentage")
        public var currentCpuUtilizationPercentage: Int32?
        @Named("currentReplicas")
        public var currentReplicas: Int32?
        @Named("desiredReplicas")
        public var desiredReplicas: Int32?
        @Named("lastScaleTime")
        public var lastScaleTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("observedGeneration")
        public var observedGeneration: Int64?

        public init(
            currentCpuUtilizationPercentage: Int32? = nil,
            currentReplicas: Int32? = nil,
            desiredReplicas: Int32? = nil,
            lastScaleTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            observedGeneration: Int64? = nil
        ) {
            self.currentCpuUtilizationPercentage = currentCpuUtilizationPercentage
            self.currentReplicas = currentReplicas
            self.desiredReplicas = desiredReplicas
            self.lastScaleTime = lastScaleTime
            self.observedGeneration = observedGeneration
        }
    }
}
