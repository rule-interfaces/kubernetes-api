import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RbacV1AggregationRule: Hashable, Sendable, JSON.Coded {
        @Named("clusterRoleSelectors")
        public var clusterRoleSelectors: [Kubernetes.MetaV1LabelSelector]?

        public init(clusterRoleSelectors: [Kubernetes.MetaV1LabelSelector]? = nil) {
            self.clusterRoleSelectors = clusterRoleSelectors
        }
    }
}
