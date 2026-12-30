import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorizationV1LabelSelectorAttributes: Hashable, Sendable, JSON.Coded {
        @Named("rawSelector")
        public var rawSelector: String?
        public var requirements: [Kubernetes.MetaV1LabelSelectorRequirement]?

        public init(rawSelector: String? = nil, requirements: [Kubernetes.MetaV1LabelSelectorRequirement]? = nil) {
            self.rawSelector = rawSelector
            self.requirements = requirements
        }
    }
}
