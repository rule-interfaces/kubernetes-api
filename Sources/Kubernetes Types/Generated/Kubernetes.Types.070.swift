import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdmissionregistrationV1alpha1MutatingAdmissionPolicyBindingSpec: Hashable, Sendable, JSON.Coded {
        @Named("matchResources")
        public var matchResources: Kubernetes.AdmissionregistrationV1alpha1MatchResources?
        @Named("paramRef")
        public var paramRef: Kubernetes.AdmissionregistrationV1alpha1ParamRef?
        @Named("policyName")
        public var policyName: String?

        public init(matchResources: Kubernetes.AdmissionregistrationV1alpha1MatchResources? = nil, paramRef: Kubernetes.AdmissionregistrationV1alpha1ParamRef? = nil, policyName: String? = nil) {
            self.matchResources = matchResources
            self.paramRef = paramRef
            self.policyName = policyName
        }
    }
}
