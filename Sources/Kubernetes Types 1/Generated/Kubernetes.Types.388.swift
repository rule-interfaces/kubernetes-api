public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoscalingV2ResourceMetricStatus: Hashable, Sendable, JSON.Coded {
        public var current: Kubernetes.AutoscalingV2MetricValueStatus?
        public var name: String?

        public init(current: Kubernetes.AutoscalingV2MetricValueStatus? = nil, name: String? = nil) {
            self.current = current
            self.name = name
        }
    }
}
