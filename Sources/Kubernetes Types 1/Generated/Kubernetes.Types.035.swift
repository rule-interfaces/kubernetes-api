import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdmissionregistrationV1MutatingWebhook: Hashable, Sendable, JSON.Coded {
        @Named("admissionReviewVersions")
        public var admissionReviewVersions: [String]
        @Named("clientConfig")
        public var clientConfig: Kubernetes.AdmissionregistrationV1WebhookClientConfig
        public var name: String
        @Named("sideEffects")
        public var sideEffects: String
        @Named("failurePolicy")
        public var failurePolicy: String?
        @Named("matchConditions")
        public var matchConditions: [Kubernetes.AdmissionregistrationV1MatchCondition]?
        @Named("matchPolicy")
        public var matchPolicy: String?
        @Named("namespaceSelector")
        public var namespaceSelector: Kubernetes.MetaV1LabelSelector?
        @Named("objectSelector")
        public var objectSelector: Kubernetes.MetaV1LabelSelector?
        @Named("reinvocationPolicy")
        public var reinvocationPolicy: String?
        public var rules: [Kubernetes.AdmissionregistrationV1RuleWithOperations]?
        @Named("timeoutSeconds")
        public var timeoutSeconds: Int32?

        public init(
            admissionReviewVersions: [String],
            clientConfig: Kubernetes.AdmissionregistrationV1WebhookClientConfig,
            name: String,
            sideEffects: String,
            failurePolicy: String? = nil,
            matchConditions: [Kubernetes.AdmissionregistrationV1MatchCondition]? = nil,
            matchPolicy: String? = nil,
            namespaceSelector: Kubernetes.MetaV1LabelSelector? = nil,
            objectSelector: Kubernetes.MetaV1LabelSelector? = nil,
            reinvocationPolicy: String? = nil,
            rules: [Kubernetes.AdmissionregistrationV1RuleWithOperations]? = nil,
            timeoutSeconds: Int32? = nil
        ) {
            self.admissionReviewVersions = admissionReviewVersions
            self.clientConfig = clientConfig
            self.name = name
            self.sideEffects = sideEffects
            self.failurePolicy = failurePolicy
            self.matchConditions = matchConditions
            self.matchPolicy = matchPolicy
            self.namespaceSelector = namespaceSelector
            self.objectSelector = objectSelector
            self.reinvocationPolicy = reinvocationPolicy
            self.rules = rules
            self.timeoutSeconds = timeoutSeconds
        }
    }
}
