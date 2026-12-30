public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkingV1IngressLoadBalancerIngress: Hashable, Sendable, JSON.Coded {
        public var hostname: String?
        public var ip: String?
        public var ports: [Kubernetes.NetworkingV1IngressPortStatus]?

        public init(hostname: String? = nil, ip: String? = nil, ports: [Kubernetes.NetworkingV1IngressPortStatus]? = nil) {
            self.hostname = hostname
            self.ip = ip
            self.ports = ports
        }
    }
}
