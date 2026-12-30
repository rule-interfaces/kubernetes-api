import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdmissionregistrationV1alpha1MutatingAdmissionPolicySpec: Hashable, Sendable, JSON.Coded {
        @Named("failurePolicy")
        public var failurePolicy: String?
        @Named("matchConditions")
        public var matchConditions: [Kubernetes.AdmissionregistrationV1alpha1MatchCondition]?
        @Named("matchConstraints")
        public var matchConstraints: Kubernetes.AdmissionregistrationV1alpha1MatchResources?
        public var mutations: [Kubernetes.AdmissionregistrationV1alpha1Mutation]?
        @Named("paramKind")
        public var paramKind: Kubernetes.AdmissionregistrationV1alpha1ParamKind?
        @Named("reinvocationPolicy")
        public var reinvocationPolicy: String?
        public var variables: [Kubernetes.AdmissionregistrationV1alpha1Variable]?

        public init(
            failurePolicy: String? = nil,
            matchConditions: [Kubernetes.AdmissionregistrationV1alpha1MatchCondition]? = nil,
            matchConstraints: Kubernetes.AdmissionregistrationV1alpha1MatchResources? = nil,
            mutations: [Kubernetes.AdmissionregistrationV1alpha1Mutation]? = nil,
            paramKind: Kubernetes.AdmissionregistrationV1alpha1ParamKind? = nil,
            reinvocationPolicy: String? = nil,
            variables: [Kubernetes.AdmissionregistrationV1alpha1Variable]? = nil
        ) {
            self.failurePolicy = failurePolicy
            self.matchConditions = matchConditions
            self.matchConstraints = matchConstraints
            self.mutations = mutations
            self.paramKind = paramKind
            self.reinvocationPolicy = reinvocationPolicy
            self.variables = variables
        }
    }
}
