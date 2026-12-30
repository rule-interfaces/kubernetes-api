public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkingV1IngressLoadBalancerStatus: Hashable, Sendable, JSON.Coded {
        public var ingress: [Kubernetes.NetworkingV1IngressLoadBalancerIngress]?

        public init(ingress: [Kubernetes.NetworkingV1IngressLoadBalancerIngress]? = nil) {
            self.ingress = ingress
        }
    }
}
