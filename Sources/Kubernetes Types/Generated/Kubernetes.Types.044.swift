import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdmissionregistrationV1MutatingAdmissionPolicySpec: Hashable, Sendable, JSON.Coded {
        @Named("failurePolicy")
        public var failurePolicy: String?
        @Named("matchConditions")
        public var matchConditions: [Kubernetes.AdmissionregistrationV1MatchCondition]?
        @Named("matchConstraints")
        public var matchConstraints: Kubernetes.AdmissionregistrationV1MatchResources?
        public var mutations: [Kubernetes.AdmissionregistrationV1Mutation]?
        @Named("paramKind")
        public var paramKind: Kubernetes.AdmissionregistrationV1ParamKind?
        @Named("reinvocationPolicy")
        public var reinvocationPolicy: String?
        public var variables: [Kubernetes.AdmissionregistrationV1Variable]?

        public init(
            failurePolicy: String? = nil,
            matchConditions: [Kubernetes.AdmissionregistrationV1MatchCondition]? = nil,
            matchConstraints: Kubernetes.AdmissionregistrationV1MatchResources? = nil,
            mutations: [Kubernetes.AdmissionregistrationV1Mutation]? = nil,
            paramKind: Kubernetes.AdmissionregistrationV1ParamKind? = nil,
            reinvocationPolicy: String? = nil,
            variables: [Kubernetes.AdmissionregistrationV1Variable]? = nil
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
