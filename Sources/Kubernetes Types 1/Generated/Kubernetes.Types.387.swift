public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoscalingV2ContainerResourceMetricStatus: Hashable, Sendable, JSON.Coded {
        public var container: String?
        public var current: Kubernetes.AutoscalingV2MetricValueStatus?
        public var name: String?

        public init(container: String? = nil, current: Kubernetes.AutoscalingV2MetricValueStatus? = nil, name: String? = nil) {
            self.container = container
            self.current = current
            self.name = name
        }
    }
}
