public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchV1PodFailurePolicy: Hashable, Sendable, JSON.Coded {
        public var rules: [Kubernetes.BatchV1PodFailurePolicyRule]?

        public init(rules: [Kubernetes.BatchV1PodFailurePolicyRule]? = nil) {
            self.rules = rules
        }
    }
}
