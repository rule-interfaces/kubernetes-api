import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdmissionregistrationV1alpha1MatchResources: Hashable, Sendable, JSON.Coded {
        @Named("excludeResourceRules")
        public var excludeResourceRules: [Kubernetes.AdmissionregistrationV1alpha1NamedRuleWithOperations]?
        @Named("matchPolicy")
        public var matchPolicy: String?
        @Named("namespaceSelector")
        public var namespaceSelector: Kubernetes.MetaV1LabelSelector?
        @Named("objectSelector")
        public var objectSelector: Kubernetes.MetaV1LabelSelector?
        @Named("resourceRules")
        public var resourceRules: [Kubernetes.AdmissionregistrationV1alpha1NamedRuleWithOperations]?

        public init(
            excludeResourceRules: [Kubernetes.AdmissionregistrationV1alpha1NamedRuleWithOperations]? = nil,
            matchPolicy: String? = nil,
            namespaceSelector: Kubernetes.MetaV1LabelSelector? = nil,
            objectSelector: Kubernetes.MetaV1LabelSelector? = nil,
            resourceRules: [Kubernetes.AdmissionregistrationV1alpha1NamedRuleWithOperations]? = nil
        ) {
            self.excludeResourceRules = excludeResourceRules
            self.matchPolicy = matchPolicy
            self.namespaceSelector = namespaceSelector
            self.objectSelector = objectSelector
            self.resourceRules = resourceRules
        }
    }
}
