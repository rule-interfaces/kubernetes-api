import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkingV1NetworkPolicyPort: Hashable, Sendable, JSON.Coded {
        @Named("endPort")
        public var endPort: Int32?
        public var port: Kubernetes.IntOrString?
        public var `protocol`: String?

        public init(endPort: Int32? = nil, port: Kubernetes.IntOrString? = nil, protocol: String? = nil) {
            self.endPort = endPort
            self.port = port
            self.`protocol` = `protocol`
        }
    }
}
