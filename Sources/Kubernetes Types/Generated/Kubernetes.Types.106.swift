import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorizationV1SubjectAccessReviewStatus: Hashable, Sendable, JSON.Coded {
        public var allowed: Bool?
        @Named("conditionalDecision")
        public var conditionalDecision: Kubernetes.AuthorizationV1ConditionsAwareDecision?
        public var denied: Bool?
        @Named("evaluationError")
        public var evaluationError: String?
        public var reason: String?

        public init(allowed: Bool? = nil, conditionalDecision: Kubernetes.AuthorizationV1ConditionsAwareDecision? = nil, denied: Bool? = nil, evaluationError: String? = nil, reason: String? = nil) {
            self.allowed = allowed
            self.conditionalDecision = conditionalDecision
            self.denied = denied
            self.evaluationError = evaluationError
            self.reason = reason
        }
    }
}
