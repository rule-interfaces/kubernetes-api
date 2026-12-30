import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1ServiceSpec: Hashable, Sendable, JSON.Coded {
        @Named("allocateLoadBalancerNodePorts")
        public var allocateLoadBalancerNodePorts: Bool?
        @Named("clusterIP")
        public var clusterIp: String?
        @Named("clusterIPs")
        public var clusterIps: [String]?
        @Named("externalIPs")
        public var externalIps: [String]?
        @Named("externalName")
        public var externalName: String?
        @Named("externalTrafficPolicy")
        public var externalTrafficPolicy: String?
        @Named("healthCheckNodePort")
        public var healthCheckNodePort: Int32?
        @Named("internalTrafficPolicy")
        public var internalTrafficPolicy: String?
        @Named("ipFamilies")
        public var ipFamilies: [String]?
        @Named("ipFamilyPolicy")
        public var ipFamilyPolicy: String?
        @Named("loadBalancerClass")
        public var loadBalancerClass: String?
        @Named("loadBalancerIP")
        public var loadBalancerIp: String?
        @Named("loadBalancerSourceRanges")
        public var loadBalancerSourceRanges: [String]?
        public var ports: [Kubernetes.CoreV1ServicePort]?
        @Named("publishNotReadyAddresses")
        public var publishNotReadyAddresses: Bool?
        public var selector: [String: String]?
        @Named("sessionAffinity")
        public var sessionAffinity: String?
        @Named("sessionAffinityConfig")
        public var sessionAffinityConfig: Kubernetes.CoreV1SessionAffinityConfig?
        @Named("trafficDistribution")
        public var trafficDistribution: String?
        public var type: String?

        public init(
            allocateLoadBalancerNodePorts: Bool? = nil,
            clusterIp: String? = nil,
            clusterIps: [String]? = nil,
            externalIps: [String]? = nil,
            externalName: String? = nil,
            externalTrafficPolicy: String? = nil,
            healthCheckNodePort: Int32? = nil,
            internalTrafficPolicy: String? = nil,
            ipFamilies: [String]? = nil,
            ipFamilyPolicy: String? = nil,
            loadBalancerClass: String? = nil,
            loadBalancerIp: String? = nil,
            loadBalancerSourceRanges: [String]? = nil,
            ports: [Kubernetes.CoreV1ServicePort]? = nil,
            publishNotReadyAddresses: Bool? = nil,
            selector: [String: String]? = nil,
            sessionAffinity: String? = nil,
            sessionAffinityConfig: Kubernetes.CoreV1SessionAffinityConfig? = nil,
            trafficDistribution: String? = nil,
            type: String? = nil
        ) {
            self.allocateLoadBalancerNodePorts = allocateLoadBalancerNodePorts
            self.clusterIp = clusterIp
            self.clusterIps = clusterIps
            self.externalIps = externalIps
            self.externalName = externalName
            self.externalTrafficPolicy = externalTrafficPolicy
            self.healthCheckNodePort = healthCheckNodePort
            self.internalTrafficPolicy = internalTrafficPolicy
            self.ipFamilies = ipFamilies
            self.ipFamilyPolicy = ipFamilyPolicy
            self.loadBalancerClass = loadBalancerClass
            self.loadBalancerIp = loadBalancerIp
            self.loadBalancerSourceRanges = loadBalancerSourceRanges
            self.ports = ports
            self.publishNotReadyAddresses = publishNotReadyAddresses
            self.selector = selector
            self.sessionAffinity = sessionAffinity
            self.sessionAffinityConfig = sessionAffinityConfig
            self.trafficDistribution = trafficDistribution
            self.type = type
        }
    }
}
