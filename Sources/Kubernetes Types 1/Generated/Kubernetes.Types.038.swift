import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetaV1APIGroup: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var versions: [Kubernetes.MetaV1GroupVersionForDiscovery]
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        @Named("preferredVersion")
        public var preferredVersion: Kubernetes.MetaV1GroupVersionForDiscovery?
        @Named("serverAddressByClientCIDRs")
        public var serverAddressByClientCidrs: [Kubernetes.MetaV1ServerAddressByClientCIDR]?

        public init(
            name: String,
            versions: [Kubernetes.MetaV1GroupVersionForDiscovery],
            apiVersion: String? = nil,
            kind: String? = nil,
            preferredVersion: Kubernetes.MetaV1GroupVersionForDiscovery? = nil,
            serverAddressByClientCidrs: [Kubernetes.MetaV1ServerAddressByClientCIDR]? = nil
        ) {
            self.name = name
            self.versions = versions
            self.apiVersion = apiVersion
            self.kind = kind
            self.preferredVersion = preferredVersion
            self.serverAddressByClientCidrs = serverAddressByClientCidrs
        }
    }
}
