import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetaV1ServerAddressByClientCIDR: Hashable, Sendable, JSON.Coded {
        @Named("clientCIDR")
        public var clientCidr: String
        @Named("serverAddress")
        public var serverAddress: String

        public init(clientCidr: String, serverAddress: String) {
            self.clientCidr = clientCidr
            self.serverAddress = serverAddress
        }
    }
}
