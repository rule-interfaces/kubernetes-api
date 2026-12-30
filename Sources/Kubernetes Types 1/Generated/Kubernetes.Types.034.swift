import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetaV1APIVersions: Hashable, Sendable, JSON.Coded {
        @Named("serverAddressByClientCIDRs")
        public var serverAddressByClientCidrs: [Kubernetes.MetaV1ServerAddressByClientCIDR]
        public var versions: [String]
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?

        public init(serverAddressByClientCidrs: [Kubernetes.MetaV1ServerAddressByClientCIDR], versions: [String], apiVersion: String? = nil, kind: String? = nil) {
            self.serverAddressByClientCidrs = serverAddressByClientCidrs
            self.versions = versions
            self.apiVersion = apiVersion
            self.kind = kind
        }
    }
}
