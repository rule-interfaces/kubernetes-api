import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1PodAffinityTerm: Hashable, Sendable, JSON.Coded {
        @Named("topologyKey")
        public var topologyKey: String
        @Named("labelSelector")
        public var labelSelector: Kubernetes.MetaV1LabelSelector?
        @Named("matchLabelKeys")
        public var matchLabelKeys: [String]?
        @Named("mismatchLabelKeys")
        public var mismatchLabelKeys: [String]?
        @Named("namespaceSelector")
        public var namespaceSelector: Kubernetes.MetaV1LabelSelector?
        public var namespaces: [String]?

        public init(
            topologyKey: String,
            labelSelector: Kubernetes.MetaV1LabelSelector? = nil,
            matchLabelKeys: [String]? = nil,
            mismatchLabelKeys: [String]? = nil,
            namespaceSelector: Kubernetes.MetaV1LabelSelector? = nil,
            namespaces: [String]? = nil
        ) {
            self.topologyKey = topologyKey
            self.labelSelector = labelSelector
            self.matchLabelKeys = matchLabelKeys
            self.mismatchLabelKeys = mismatchLabelKeys
            self.namespaceSelector = namespaceSelector
            self.namespaces = namespaces
        }
    }
}
