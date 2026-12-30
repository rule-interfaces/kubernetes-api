import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1EndpointPort: Hashable, Sendable, JSON.Coded {
        public var port: Int32
        @Named("appProtocol")
        public var appProtocol: String?
        public var name: String?
        public var `protocol`: String?

        public init(port: Int32, appProtocol: String? = nil, name: String? = nil, protocol: String? = nil) {
            self.port = port
            self.appProtocol = appProtocol
            self.name = name
            self.`protocol` = `protocol`
        }
    }
}
