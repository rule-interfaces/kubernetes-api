import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1LoadBalancerIngress: Hashable, Sendable, JSON.Coded {
        public var hostname: String?
        public var ip: String?
        @Named("ipMode")
        public var ipMode: String?
        public var ports: [Kubernetes.CoreV1PortStatus]?

        public init(hostname: String? = nil, ip: String? = nil, ipMode: String? = nil, ports: [Kubernetes.CoreV1PortStatus]? = nil) {
            self.hostname = hostname
            self.ip = ip
            self.ipMode = ipMode
            self.ports = ports
        }
    }
}
