import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdmissionregistrationV1MutatingAdmissionPolicyBindingSpec: Hashable, Sendable, JSON.Coded {
        @Named("matchResources")
        public var matchResources: Kubernetes.AdmissionregistrationV1MatchResources?
        @Named("paramRef")
        public var paramRef: Kubernetes.AdmissionregistrationV1ParamRef?
        @Named("policyName")
        public var policyName: String?

        public init(matchResources: Kubernetes.AdmissionregistrationV1MatchResources? = nil, paramRef: Kubernetes.AdmissionregistrationV1ParamRef? = nil, policyName: String? = nil) {
            self.matchResources = matchResources
            self.paramRef = paramRef
            self.policyName = policyName
        }
    }
}
