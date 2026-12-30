public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkingV1IngressServiceBackend: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var port: Kubernetes.NetworkingV1ServiceBackendPort?

        public init(name: String, port: Kubernetes.NetworkingV1ServiceBackendPort? = nil) {
            self.name = name
            self.port = port
        }
    }
}
