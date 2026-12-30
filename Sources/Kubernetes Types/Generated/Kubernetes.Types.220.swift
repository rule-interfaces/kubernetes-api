import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1alpha3DeviceTaintRule: Hashable, Sendable, JSON.Coded {
        public var spec: Kubernetes.ResourceV1alpha3DeviceTaintRuleSpec
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        public var status: Kubernetes.ResourceV1alpha3DeviceTaintRuleStatus?

        public init(
            spec: Kubernetes.ResourceV1alpha3DeviceTaintRuleSpec,
            apiVersion: String? = nil,
            kind: String? = nil,
            metadata: Kubernetes.MetaV1ObjectMeta? = nil,
            status: Kubernetes.ResourceV1alpha3DeviceTaintRuleStatus? = nil
        ) {
            self.spec = spec
            self.apiVersion = apiVersion
            self.kind = kind
            self.metadata = metadata
            self.status = status
        }
    }
}
