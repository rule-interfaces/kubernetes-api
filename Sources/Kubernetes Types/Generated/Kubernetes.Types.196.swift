import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RbacV1ClusterRole: Hashable, Sendable, JSON.Coded {
        @Named("aggregationRule")
        public var aggregationRule: Kubernetes.RbacV1AggregationRule?
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        public var rules: [Kubernetes.RbacV1PolicyRule]?

        public init(
            aggregationRule: Kubernetes.RbacV1AggregationRule? = nil,
            apiVersion: String? = nil,
            kind: String? = nil,
            metadata: Kubernetes.MetaV1ObjectMeta? = nil,
            rules: [Kubernetes.RbacV1PolicyRule]? = nil
        ) {
            self.aggregationRule = aggregationRule
            self.apiVersion = apiVersion
            self.kind = kind
            self.metadata = metadata
            self.rules = rules
        }
    }
}
