public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkingV1HTTPIngressRuleValue: Hashable, Sendable, JSON.Coded {
        public var paths: [Kubernetes.NetworkingV1HTTPIngressPath]

        public init(paths: [Kubernetes.NetworkingV1HTTPIngressPath]) {
            self.paths = paths
        }
    }
}
