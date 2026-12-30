import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiscoveryV1EndpointPort: Hashable, Sendable, JSON.Coded {
        @Named("appProtocol")
        public var appProtocol: String?
        public var name: String?
        public var port: Int32?
        public var `protocol`: String?

        public init(appProtocol: String? = nil, name: String? = nil, port: Int32? = nil, protocol: String? = nil) {
            self.appProtocol = appProtocol
            self.name = name
            self.port = port
            self.`protocol` = `protocol`
        }
    }
}
