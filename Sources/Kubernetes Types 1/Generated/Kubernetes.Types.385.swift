public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoscalingV2ContainerResourceMetricSource: Hashable, Sendable, JSON.Coded {
        public var container: String
        public var name: String
        public var target: Kubernetes.AutoscalingV2MetricTarget

        public init(container: String, name: String, target: Kubernetes.AutoscalingV2MetricTarget) {
            self.container = container
            self.name = name
            self.target = target
        }
    }
}
