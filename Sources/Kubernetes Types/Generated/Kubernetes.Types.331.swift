import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoscalingV2ObjectMetricSource: Hashable, Sendable, JSON.Coded {
        @Named("describedObject")
        public var describedObject: Kubernetes.AutoscalingV2CrossVersionObjectReference
        public var metric: Kubernetes.AutoscalingV2MetricIdentifier
        public var target: Kubernetes.AutoscalingV2MetricTarget

        public init(describedObject: Kubernetes.AutoscalingV2CrossVersionObjectReference, metric: Kubernetes.AutoscalingV2MetricIdentifier, target: Kubernetes.AutoscalingV2MetricTarget) {
            self.describedObject = describedObject
            self.metric = metric
            self.target = target
        }
    }
}
