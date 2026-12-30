import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkingV1HTTPIngressPath: Hashable, Sendable, JSON.Coded {
        public var backend: Kubernetes.NetworkingV1IngressBackend
        @Named("pathType")
        public var pathType: String
        public var path: String?

        public init(backend: Kubernetes.NetworkingV1IngressBackend, pathType: String, path: String? = nil) {
            self.backend = backend
            self.pathType = pathType
            self.path = path
        }
    }
}
