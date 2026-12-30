import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiscoveryV1Endpoint: Hashable, Sendable, JSON.Coded {
        public var addresses: [String]
        public var conditions: Kubernetes.DiscoveryV1EndpointConditions?
        @Named("deprecatedTopology")
        public var deprecatedTopology: [String: String]?
        public var hints: Kubernetes.DiscoveryV1EndpointHints?
        public var hostname: String?
        @Named("nodeName")
        public var nodeName: String?
        @Named("targetRef")
        public var targetRef: Kubernetes.CoreV1ObjectReference?
        public var zone: String?

        public init(
            addresses: [String],
            conditions: Kubernetes.DiscoveryV1EndpointConditions? = nil,
            deprecatedTopology: [String: String]? = nil,
            hints: Kubernetes.DiscoveryV1EndpointHints? = nil,
            hostname: String? = nil,
            nodeName: String? = nil,
            targetRef: Kubernetes.CoreV1ObjectReference? = nil,
            zone: String? = nil
        ) {
            self.addresses = addresses
            self.conditions = conditions
            self.deprecatedTopology = deprecatedTopology
            self.hints = hints
            self.hostname = hostname
            self.nodeName = nodeName
            self.targetRef = targetRef
            self.zone = zone
        }
    }
}
