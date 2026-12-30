import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorizationV1ConditionsAwareDecision: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var allow: Kubernetes.AuthorizationV1UnconditionalDecision?
        @Named("conditionsMap")
        public var conditionsMap: Kubernetes.AuthorizationV1ConditionsMap?
        public var deny: Kubernetes.AuthorizationV1UnconditionalDecision?
        @Named("noOpinion")
        public var noOpinion: Kubernetes.AuthorizationV1UnconditionalDecision?
        public var union: [Kubernetes.AuthorizationV1NamedConditionsAwareDecision]?

        public init(
            type: String,
            allow: Kubernetes.AuthorizationV1UnconditionalDecision? = nil,
            conditionsMap: Kubernetes.AuthorizationV1ConditionsMap? = nil,
            deny: Kubernetes.AuthorizationV1UnconditionalDecision? = nil,
            noOpinion: Kubernetes.AuthorizationV1UnconditionalDecision? = nil,
            union: [Kubernetes.AuthorizationV1NamedConditionsAwareDecision]? = nil
        ) {
            self.type = type
            self.allow = allow
            self.conditionsMap = conditionsMap
            self.deny = deny
            self.noOpinion = noOpinion
            self.union = union
        }
    }
}
