import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1TopologySelectorTerm: Hashable, Sendable, JSON.Coded {
        @Named("matchLabelExpressions")
        public var matchLabelExpressions: [Kubernetes.CoreV1TopologySelectorLabelRequirement]?

        public init(matchLabelExpressions: [Kubernetes.CoreV1TopologySelectorLabelRequirement]? = nil) {
            self.matchLabelExpressions = matchLabelExpressions
        }
    }
}
