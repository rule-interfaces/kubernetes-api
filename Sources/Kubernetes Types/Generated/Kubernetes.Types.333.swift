public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoscalingV2ExternalMetricStatus: Hashable, Sendable, JSON.Coded {
        public var current: Kubernetes.AutoscalingV2MetricValueStatus?
        public var metric: Kubernetes.AutoscalingV2MetricIdentifier?

        public init(current: Kubernetes.AutoscalingV2MetricValueStatus? = nil, metric: Kubernetes.AutoscalingV2MetricIdentifier? = nil) {
            self.current = current
            self.metric = metric
        }
    }
}
