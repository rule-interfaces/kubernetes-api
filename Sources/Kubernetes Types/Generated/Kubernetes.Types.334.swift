import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoscalingV2ObjectMetricStatus: Hashable, Sendable, JSON.Coded {
        public var current: Kubernetes.AutoscalingV2MetricValueStatus?
        @Named("describedObject")
        public var describedObject: Kubernetes.AutoscalingV2CrossVersionObjectReference?
        public var metric: Kubernetes.AutoscalingV2MetricIdentifier?

        public init(
            current: Kubernetes.AutoscalingV2MetricValueStatus? = nil,
            describedObject: Kubernetes.AutoscalingV2CrossVersionObjectReference? = nil,
            metric: Kubernetes.AutoscalingV2MetricIdentifier? = nil
        ) {
            self.current = current
            self.describedObject = describedObject
            self.metric = metric
        }
    }
}
