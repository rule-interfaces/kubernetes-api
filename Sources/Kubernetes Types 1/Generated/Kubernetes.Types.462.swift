public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoscalingV2MetricIdentifier: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var selector: Kubernetes.MetaV1LabelSelector?

        public init(name: String, selector: Kubernetes.MetaV1LabelSelector? = nil) {
            self.name = name
            self.selector = selector
        }
    }
}
