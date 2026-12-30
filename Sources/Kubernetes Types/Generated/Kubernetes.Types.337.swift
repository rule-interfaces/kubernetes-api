import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkingV1NetworkPolicyPeer: Hashable, Sendable, JSON.Coded {
        @Named("ipBlock")
        public var ipBlock: Kubernetes.NetworkingV1IPBlock?
        @Named("namespaceSelector")
        public var namespaceSelector: Kubernetes.MetaV1LabelSelector?
        @Named("podSelector")
        public var podSelector: Kubernetes.MetaV1LabelSelector?

        public init(ipBlock: Kubernetes.NetworkingV1IPBlock? = nil, namespaceSelector: Kubernetes.MetaV1LabelSelector? = nil, podSelector: Kubernetes.MetaV1LabelSelector? = nil) {
            self.ipBlock = ipBlock
            self.namespaceSelector = namespaceSelector
            self.podSelector = podSelector
        }
    }
}
