import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1ServicePort: Hashable, Sendable, JSON.Coded {
        public var port: Int32
        @Named("appProtocol")
        public var appProtocol: String?
        public var name: String?
        @Named("nodePort")
        public var nodePort: Int32?
        public var `protocol`: String?
        @Named("targetPort")
        public var targetPort: Kubernetes.IntOrString?

        public init(port: Int32, appProtocol: String? = nil, name: String? = nil, nodePort: Int32? = nil, protocol: String? = nil, targetPort: Kubernetes.IntOrString? = nil) {
            self.port = port
            self.appProtocol = appProtocol
            self.name = name
            self.nodePort = nodePort
            self.`protocol` = `protocol`
            self.targetPort = targetPort
        }
    }
}
