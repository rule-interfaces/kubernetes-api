import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorizationV1UnconditionalDecision: Hashable, Sendable, JSON.Coded {
        @Named("evaluationError")
        public var evaluationError: String?
        public var reason: String?

        public init(evaluationError: String? = nil, reason: String? = nil) {
            self.evaluationError = evaluationError
            self.reason = reason
        }
    }
}
