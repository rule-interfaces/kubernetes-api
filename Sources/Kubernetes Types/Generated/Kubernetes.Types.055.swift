import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdmissionregistrationV1ValidatingAdmissionPolicySpec: Hashable, Sendable, JSON.Coded {
        @Named("auditAnnotations")
        public var auditAnnotations: [Kubernetes.AdmissionregistrationV1AuditAnnotation]?
        @Named("failurePolicy")
        public var failurePolicy: String?
        @Named("matchConditions")
        public var matchConditions: [Kubernetes.AdmissionregistrationV1MatchCondition]?
        @Named("matchConstraints")
        public var matchConstraints: Kubernetes.AdmissionregistrationV1MatchResources?
        @Named("paramKind")
        public var paramKind: Kubernetes.AdmissionregistrationV1ParamKind?
        public var validations: [Kubernetes.AdmissionregistrationV1Validation]?
        public var variables: [Kubernetes.AdmissionregistrationV1Variable]?

        public init(
            auditAnnotations: [Kubernetes.AdmissionregistrationV1AuditAnnotation]? = nil,
            failurePolicy: String? = nil,
            matchConditions: [Kubernetes.AdmissionregistrationV1MatchCondition]? = nil,
            matchConstraints: Kubernetes.AdmissionregistrationV1MatchResources? = nil,
            paramKind: Kubernetes.AdmissionregistrationV1ParamKind? = nil,
            validations: [Kubernetes.AdmissionregistrationV1Validation]? = nil,
            variables: [Kubernetes.AdmissionregistrationV1Variable]? = nil
        ) {
            self.auditAnnotations = auditAnnotations
            self.failurePolicy = failurePolicy
            self.matchConditions = matchConditions
            self.matchConstraints = matchConstraints
            self.paramKind = paramKind
            self.validations = validations
            self.variables = variables
        }
    }
}
