import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkingV1IngressStatus: Hashable, Sendable, JSON.Coded {
        @Named("loadBalancer")
        public var loadBalancer: Kubernetes.NetworkingV1IngressLoadBalancerStatus?

        public init(loadBalancer: Kubernetes.NetworkingV1IngressLoadBalancerStatus? = nil) {
            self.loadBalancer = loadBalancer
        }
    }
}
