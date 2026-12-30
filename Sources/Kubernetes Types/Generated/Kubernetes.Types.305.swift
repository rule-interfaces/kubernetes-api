public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkingV1IngressRule: Hashable, Sendable, JSON.Coded {
        public var host: String?
        public var http: Kubernetes.NetworkingV1HTTPIngressRuleValue?

        public init(host: String? = nil, http: Kubernetes.NetworkingV1HTTPIngressRuleValue? = nil) {
            self.host = host
            self.http = http
        }
    }
}
