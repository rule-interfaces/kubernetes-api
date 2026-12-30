import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1ScopeSelector: Hashable, Sendable, JSON.Coded {
        @Named("matchExpressions")
        public var matchExpressions: [Kubernetes.CoreV1ScopedResourceSelectorRequirement]?

        public init(matchExpressions: [Kubernetes.CoreV1ScopedResourceSelectorRequirement]? = nil) {
            self.matchExpressions = matchExpressions
        }
    }
}
