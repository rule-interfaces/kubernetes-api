import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1ServiceStatus: Hashable, Sendable, JSON.Coded {
        public var conditions: [Kubernetes.MetaV1Condition]?
        @Named("loadBalancer")
        public var loadBalancer: Kubernetes.CoreV1LoadBalancerStatus?

        public init(conditions: [Kubernetes.MetaV1Condition]? = nil, loadBalancer: Kubernetes.CoreV1LoadBalancerStatus? = nil) {
            self.conditions = conditions
            self.loadBalancer = loadBalancer
        }
    }
}
