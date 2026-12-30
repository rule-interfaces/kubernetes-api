public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkingV1IngressBackend: Hashable, Sendable, JSON.Coded {
        public var resource: Kubernetes.CoreV1TypedLocalObjectReference?
        public var service: Kubernetes.NetworkingV1IngressServiceBackend?

        public init(resource: Kubernetes.CoreV1TypedLocalObjectReference? = nil, service: Kubernetes.NetworkingV1IngressServiceBackend? = nil) {
            self.resource = resource
            self.service = service
        }
    }
}
