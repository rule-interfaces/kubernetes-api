import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorizationV1ConditionsMap: Hashable, Sendable, JSON.Coded {
        @Named("allowConditions")
        public var allowConditions: [Kubernetes.AuthorizationV1Condition]?
        @Named("denyConditions")
        public var denyConditions: [Kubernetes.AuthorizationV1Condition]?
        @Named("noOpinionConditions")
        public var noOpinionConditions: [Kubernetes.AuthorizationV1Condition]?

        public init(
            allowConditions: [Kubernetes.AuthorizationV1Condition]? = nil,
            denyConditions: [Kubernetes.AuthorizationV1Condition]? = nil,
            noOpinionConditions: [Kubernetes.AuthorizationV1Condition]? = nil
        ) {
            self.allowConditions = allowConditions
            self.denyConditions = denyConditions
            self.noOpinionConditions = noOpinionConditions
        }
    }
}
