import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1NodeSelector: Hashable, Sendable, JSON.Coded {
        @Named("nodeSelectorTerms")
        public var nodeSelectorTerms: [Kubernetes.CoreV1NodeSelectorTerm]

        public init(nodeSelectorTerms: [Kubernetes.CoreV1NodeSelectorTerm]) {
            self.nodeSelectorTerms = nodeSelectorTerms
        }
    }
}
