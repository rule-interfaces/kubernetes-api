import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1EndpointSubset: Hashable, Sendable, JSON.Coded {
        public var addresses: [Kubernetes.CoreV1EndpointAddress]?
        @Named("notReadyAddresses")
        public var notReadyAddresses: [Kubernetes.CoreV1EndpointAddress]?
        public var ports: [Kubernetes.CoreV1EndpointPort]?

        public init(addresses: [Kubernetes.CoreV1EndpointAddress]? = nil, notReadyAddresses: [Kubernetes.CoreV1EndpointAddress]? = nil, ports: [Kubernetes.CoreV1EndpointPort]? = nil) {
            self.addresses = addresses
            self.notReadyAddresses = notReadyAddresses
            self.ports = ports
        }
    }
}
