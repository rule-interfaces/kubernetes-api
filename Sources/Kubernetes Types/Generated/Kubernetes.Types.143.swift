import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiscoveryV1EndpointSlice: Hashable, Sendable, JSON.Coded {
        @Named("addressType")
        public var addressType: String
        @Named("apiVersion")
        public var apiVersion: String?
        public var endpoints: [Kubernetes.DiscoveryV1Endpoint]?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        public var ports: [Kubernetes.DiscoveryV1EndpointPort]?

        public init(
            addressType: String,
            apiVersion: String? = nil,
            endpoints: [Kubernetes.DiscoveryV1Endpoint]? = nil,
            kind: String? = nil,
            metadata: Kubernetes.MetaV1ObjectMeta? = nil,
            ports: [Kubernetes.DiscoveryV1EndpointPort]? = nil
        ) {
            self.addressType = addressType
            self.apiVersion = apiVersion
            self.endpoints = endpoints
            self.kind = kind
            self.metadata = metadata
            self.ports = ports
        }
    }
}
