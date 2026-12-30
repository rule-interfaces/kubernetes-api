import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorizationV1SubjectRulesReviewStatus: Hashable, Sendable, JSON.Coded {
        @Named("evaluationError")
        public var evaluationError: String?
        public var incomplete: Bool?
        @Named("nonResourceRules")
        public var nonResourceRules: [Kubernetes.AuthorizationV1NonResourceRule]?
        @Named("resourceRules")
        public var resourceRules: [Kubernetes.AuthorizationV1ResourceRule]?

        public init(
            evaluationError: String? = nil,
            incomplete: Bool? = nil,
            nonResourceRules: [Kubernetes.AuthorizationV1NonResourceRule]? = nil,
            resourceRules: [Kubernetes.AuthorizationV1ResourceRule]? = nil
        ) {
            self.evaluationError = evaluationError
            self.incomplete = incomplete
            self.nonResourceRules = nonResourceRules
            self.resourceRules = resourceRules
        }
    }
}
