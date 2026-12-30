public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoscalingV2ExternalMetricSource: Hashable, Sendable, JSON.Coded {
        public var metric: Kubernetes.AutoscalingV2MetricIdentifier
        public var target: Kubernetes.AutoscalingV2MetricTarget

        public init(metric: Kubernetes.AutoscalingV2MetricIdentifier, target: Kubernetes.AutoscalingV2MetricTarget) {
            self.metric = metric
            self.target = target
        }
    }
}
