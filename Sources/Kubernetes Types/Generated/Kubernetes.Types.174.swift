import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkingV1IngressSpec: Hashable, Sendable, JSON.Coded {
        @Named("defaultBackend")
        public var defaultBackend: Kubernetes.NetworkingV1IngressBackend?
        @Named("ingressClassName")
        public var ingressClassName: String?
        public var rules: [Kubernetes.NetworkingV1IngressRule]?
        public var tls: [Kubernetes.NetworkingV1IngressTLS]?

        public init(
            defaultBackend: Kubernetes.NetworkingV1IngressBackend? = nil,
            ingressClassName: String? = nil,
            rules: [Kubernetes.NetworkingV1IngressRule]? = nil,
            tls: [Kubernetes.NetworkingV1IngressTLS]? = nil
        ) {
            self.defaultBackend = defaultBackend
            self.ingressClassName = ingressClassName
            self.rules = rules
            self.tls = tls
        }
    }
}
