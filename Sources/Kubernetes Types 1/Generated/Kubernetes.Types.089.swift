public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkingV1IngressClassSpec: Hashable, Sendable, JSON.Coded {
        public var controller: String
        public var parameters: Kubernetes.NetworkingV1IngressClassParametersReference?

        public init(controller: String, parameters: Kubernetes.NetworkingV1IngressClassParametersReference? = nil) {
            self.controller = controller
            self.parameters = parameters
        }
    }
}
