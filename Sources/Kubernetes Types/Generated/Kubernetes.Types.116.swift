public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoscalingV2HorizontalPodAutoscalerStatus: Hashable, Sendable, JSON.Coded {
        public var conditions: [Kubernetes.AutoscalingV2HorizontalPodAutoscalerCondition]?
        @Named("currentMetrics")
        public var currentMetrics: [Kubernetes.AutoscalingV2MetricStatus]?
        @Named("currentReplicas")
        public var currentReplicas: Int32?
        @Named("desiredReplicas")
        public var desiredReplicas: Int32?
        @Named("lastScaleTime")
        public var lastScaleTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("observedGeneration")
        public var observedGeneration: Int64?

        public init(
            conditions: [Kubernetes.AutoscalingV2HorizontalPodAutoscalerCondition]? = nil,
            currentMetrics: [Kubernetes.AutoscalingV2MetricStatus]? = nil,
            currentReplicas: Int32? = nil,
            desiredReplicas: Int32? = nil,
            lastScaleTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            observedGeneration: Int64? = nil
        ) {
            self.conditions = conditions
            self.currentMetrics = currentMetrics
            self.currentReplicas = currentReplicas
            self.desiredReplicas = desiredReplicas
            self.lastScaleTime = lastScaleTime
            self.observedGeneration = observedGeneration
        }
    }
}
