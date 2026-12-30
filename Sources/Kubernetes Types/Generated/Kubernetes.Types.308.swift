public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkingV1NetworkPolicyIngressRule: Hashable, Sendable, JSON.Coded {
        public var from: [Kubernetes.NetworkingV1NetworkPolicyPeer]?
        public var ports: [Kubernetes.NetworkingV1NetworkPolicyPort]?

        public init(from: [Kubernetes.NetworkingV1NetworkPolicyPeer]? = nil, ports: [Kubernetes.NetworkingV1NetworkPolicyPort]? = nil) {
            self.from = from
            self.ports = ports
        }
    }
}
