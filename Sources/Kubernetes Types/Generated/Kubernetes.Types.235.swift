public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1beta2ResourceClaimTemplateSpec: Hashable, Sendable, JSON.Coded {
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        public var spec: Kubernetes.ResourceV1beta2ResourceClaimSpec?

        public init(metadata: Kubernetes.MetaV1ObjectMeta? = nil, spec: Kubernetes.ResourceV1beta2ResourceClaimSpec? = nil) {
            self.metadata = metadata
            self.spec = spec
        }
    }
}
