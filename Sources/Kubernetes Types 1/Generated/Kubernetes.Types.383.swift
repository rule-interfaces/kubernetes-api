import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorizationV1NamedConditionsAwareDecision: Hashable, Sendable, JSON.Coded {
        @Named("authorizerName")
        public var authorizerName: String
        public var decision: Kubernetes.AuthorizationV1ConditionsAwareDecision

        public init(authorizerName: String, decision: Kubernetes.AuthorizationV1ConditionsAwareDecision) {
            self.authorizerName = authorizerName
            self.decision = decision
        }
    }
}
