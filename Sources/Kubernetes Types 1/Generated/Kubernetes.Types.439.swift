public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1TCPSocketAction: Hashable, Sendable, JSON.Coded {
        public var port: Kubernetes.IntOrString
        public var host: String?

        public init(port: Kubernetes.IntOrString, host: String? = nil) {
            self.port = port
            self.host = host
        }
    }
}
