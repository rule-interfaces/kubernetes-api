public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorizationV1SelfSubjectRulesReviewSpec: Hashable, Sendable, JSON.Coded {
        public var namespace: String

        public init(namespace: String) {
            self.namespace = namespace
        }
    }
}
