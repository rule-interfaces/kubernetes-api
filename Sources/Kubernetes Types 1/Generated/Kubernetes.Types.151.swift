public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1LoadBalancerStatus: Hashable, Sendable, JSON.Coded {
        public var ingress: [Kubernetes.CoreV1LoadBalancerIngress]?

        public init(ingress: [Kubernetes.CoreV1LoadBalancerIngress]? = nil) {
            self.ingress = ingress
        }
    }
}
