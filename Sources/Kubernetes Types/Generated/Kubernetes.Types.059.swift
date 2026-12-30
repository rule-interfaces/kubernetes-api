import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdmissionregistrationV1ValidatingAdmissionPolicyBindingSpec: Hashable, Sendable, JSON.Coded {
        @Named("policyName")
        public var policyName: String
        @Named("validationActions")
        public var validationActions: [String]
        @Named("matchResources")
        public var matchResources: Kubernetes.AdmissionregistrationV1MatchResources?
        @Named("paramRef")
        public var paramRef: Kubernetes.AdmissionregistrationV1ParamRef?

        public init(
            policyName: String,
            validationActions: [String],
            matchResources: Kubernetes.AdmissionregistrationV1MatchResources? = nil,
            paramRef: Kubernetes.AdmissionregistrationV1ParamRef? = nil
        ) {
            self.policyName = policyName
            self.validationActions = validationActions
            self.matchResources = matchResources
            self.paramRef = paramRef
        }
    }
}
