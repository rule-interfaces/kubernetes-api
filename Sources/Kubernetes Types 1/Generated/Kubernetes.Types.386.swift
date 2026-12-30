public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoscalingV2ResourceMetricSource: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var target: Kubernetes.AutoscalingV2MetricTarget

        public init(name: String, target: Kubernetes.AutoscalingV2MetricTarget) {
            self.name = name
            self.target = target
        }
    }
}
