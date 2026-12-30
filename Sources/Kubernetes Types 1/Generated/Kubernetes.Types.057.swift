import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoscalingV1HorizontalPodAutoscalerSpec: Hashable, Sendable, JSON.Coded {
        @Named("maxReplicas")
        public var maxReplicas: Int32
        @Named("scaleTargetRef")
        public var scaleTargetRef: Kubernetes.AutoscalingV1CrossVersionObjectReference
        @Named("minReplicas")
        public var minReplicas: Int32?
        @Named("targetCPUUtilizationPercentage")
        public var targetCpuUtilizationPercentage: Int32?

        public init(maxReplicas: Int32, scaleTargetRef: Kubernetes.AutoscalingV1CrossVersionObjectReference, minReplicas: Int32? = nil, targetCpuUtilizationPercentage: Int32? = nil) {
            self.maxReplicas = maxReplicas
            self.scaleTargetRef = scaleTargetRef
            self.minReplicas = minReplicas
            self.targetCpuUtilizationPercentage = targetCpuUtilizationPercentage
        }
    }
}
