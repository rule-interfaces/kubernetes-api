import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiscoveryV1EndpointHints: Hashable, Sendable, JSON.Coded {
        @Named("forNodes")
        public var forNodes: [Kubernetes.DiscoveryV1ForNode]?
        @Named("forZones")
        public var forZones: [Kubernetes.DiscoveryV1ForZone]?

        public init(forNodes: [Kubernetes.DiscoveryV1ForNode]? = nil, forZones: [Kubernetes.DiscoveryV1ForZone]? = nil) {
            self.forNodes = forNodes
            self.forZones = forZones
        }
    }
}
