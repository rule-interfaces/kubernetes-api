import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoscalingV2HorizontalPodAutoscalerSpec: Hashable, Sendable, JSON.Coded {
        @Named("maxReplicas")
        public var maxReplicas: Int32
        @Named("scaleTargetRef")
        public var scaleTargetRef: Kubernetes.AutoscalingV2CrossVersionObjectReference
        public var behavior: Kubernetes.AutoscalingV2HorizontalPodAutoscalerBehavior?
        public var metrics: [Kubernetes.AutoscalingV2MetricSpec]?
        @Named("minReplicas")
        public var minReplicas: Int32?

        public init(
            maxReplicas: Int32,
            scaleTargetRef: Kubernetes.AutoscalingV2CrossVersionObjectReference,
            behavior: Kubernetes.AutoscalingV2HorizontalPodAutoscalerBehavior? = nil,
            metrics: [Kubernetes.AutoscalingV2MetricSpec]? = nil,
            minReplicas: Int32? = nil
        ) {
            self.maxReplicas = maxReplicas
            self.scaleTargetRef = scaleTargetRef
            self.behavior = behavior
            self.metrics = metrics
            self.minReplicas = minReplicas
        }
    }
}
