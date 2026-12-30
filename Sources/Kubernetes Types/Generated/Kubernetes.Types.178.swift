import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkingV1NetworkPolicySpec: Hashable, Sendable, JSON.Coded {
        public var egress: [Kubernetes.NetworkingV1NetworkPolicyEgressRule]?
        public var ingress: [Kubernetes.NetworkingV1NetworkPolicyIngressRule]?
        @Named("podSelector")
        public var podSelector: Kubernetes.MetaV1LabelSelector?
        @Named("policyTypes")
        public var policyTypes: [String]?

        public init(
            egress: [Kubernetes.NetworkingV1NetworkPolicyEgressRule]? = nil,
            ingress: [Kubernetes.NetworkingV1NetworkPolicyIngressRule]? = nil,
            podSelector: Kubernetes.MetaV1LabelSelector? = nil,
            policyTypes: [String]? = nil
        ) {
            self.egress = egress
            self.ingress = ingress
            self.podSelector = podSelector
            self.policyTypes = policyTypes
        }
    }
}
