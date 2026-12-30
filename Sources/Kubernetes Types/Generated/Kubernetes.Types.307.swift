public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkingV1NetworkPolicyEgressRule: Hashable, Sendable, JSON.Coded {
        public var ports: [Kubernetes.NetworkingV1NetworkPolicyPort]?
        public var to: [Kubernetes.NetworkingV1NetworkPolicyPeer]?

        public init(ports: [Kubernetes.NetworkingV1NetworkPolicyPort]? = nil, to: [Kubernetes.NetworkingV1NetworkPolicyPeer]? = nil) {
            self.ports = ports
            self.to = to
        }
    }
}
