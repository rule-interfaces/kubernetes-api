import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorizationV1FieldSelectorAttributes: Hashable, Sendable, JSON.Coded {
        @Named("rawSelector")
        public var rawSelector: String?
        public var requirements: [Kubernetes.MetaV1FieldSelectorRequirement]?

        public init(rawSelector: String? = nil, requirements: [Kubernetes.MetaV1FieldSelectorRequirement]? = nil) {
            self.rawSelector = rawSelector
            self.requirements = requirements
        }
    }
}
