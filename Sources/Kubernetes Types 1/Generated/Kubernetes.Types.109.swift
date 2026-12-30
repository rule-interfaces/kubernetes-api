import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetaV1LabelSelector: Hashable, Sendable, JSON.Coded {
        @Named("matchExpressions")
        public var matchExpressions: [Kubernetes.MetaV1LabelSelectorRequirement]?
        @Named("matchLabels")
        public var matchLabels: [String: String]?

        public init(matchExpressions: [Kubernetes.MetaV1LabelSelectorRequirement]? = nil, matchLabels: [String: String]? = nil) {
            self.matchExpressions = matchExpressions
            self.matchLabels = matchLabels
        }
    }
}
