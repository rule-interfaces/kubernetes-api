import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdmissionregistrationV1beta1MutatingAdmissionPolicySpec: Hashable, Sendable, JSON.Coded {
        @Named("failurePolicy")
        public var failurePolicy: String?
        @Named("matchConditions")
        public var matchConditions: [Kubernetes.AdmissionregistrationV1beta1MatchCondition]?
        @Named("matchConstraints")
        public var matchConstraints: Kubernetes.AdmissionregistrationV1beta1MatchResources?
        public var mutations: [Kubernetes.AdmissionregistrationV1beta1Mutation]?
        @Named("paramKind")
        public var paramKind: Kubernetes.AdmissionregistrationV1beta1ParamKind?
        @Named("reinvocationPolicy")
        public var reinvocationPolicy: String?
        public var variables: [Kubernetes.AdmissionregistrationV1beta1Variable]?

        public init(
            failurePolicy: String? = nil,
            matchConditions: [Kubernetes.AdmissionregistrationV1beta1MatchCondition]? = nil,
            matchConstraints: Kubernetes.AdmissionregistrationV1beta1MatchResources? = nil,
            mutations: [Kubernetes.AdmissionregistrationV1beta1Mutation]? = nil,
            paramKind: Kubernetes.AdmissionregistrationV1beta1ParamKind? = nil,
            reinvocationPolicy: String? = nil,
            variables: [Kubernetes.AdmissionregistrationV1beta1Variable]? = nil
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
