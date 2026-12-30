import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1NodeSelectorTerm: Hashable, Sendable, JSON.Coded {
        @Named("matchExpressions")
        public var matchExpressions: [Kubernetes.CoreV1NodeSelectorRequirement]?
        @Named("matchFields")
        public var matchFields: [Kubernetes.CoreV1NodeSelectorRequirement]?

        public init(matchExpressions: [Kubernetes.CoreV1NodeSelectorRequirement]? = nil, matchFields: [Kubernetes.CoreV1NodeSelectorRequirement]? = nil) {
            self.matchExpressions = matchExpressions
            self.matchFields = matchFields
        }
    }
}
