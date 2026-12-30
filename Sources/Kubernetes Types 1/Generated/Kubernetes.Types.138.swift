import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1TopologySpreadConstraint: Hashable, Sendable, JSON.Coded {
        @Named("maxSkew")
        public var maxSkew: Int32
        @Named("topologyKey")
        public var topologyKey: String
        @Named("whenUnsatisfiable")
        public var whenUnsatisfiable: String
        @Named("labelSelector")
        public var labelSelector: Kubernetes.MetaV1LabelSelector?
        @Named("matchLabelKeys")
        public var matchLabelKeys: [String]?
        @Named("minDomains")
        public var minDomains: Int32?
        @Named("nodeAffinityPolicy")
        public var nodeAffinityPolicy: String?
        @Named("nodeTaintsPolicy")
        public var nodeTaintsPolicy: String?

        public init(
            maxSkew: Int32,
            topologyKey: String,
            whenUnsatisfiable: String,
            labelSelector: Kubernetes.MetaV1LabelSelector? = nil,
            matchLabelKeys: [String]? = nil,
            minDomains: Int32? = nil,
            nodeAffinityPolicy: String? = nil,
            nodeTaintsPolicy: String? = nil
        ) {
            self.maxSkew = maxSkew
            self.topologyKey = topologyKey
            self.whenUnsatisfiable = whenUnsatisfiable
            self.labelSelector = labelSelector
            self.matchLabelKeys = matchLabelKeys
            self.minDomains = minDomains
            self.nodeAffinityPolicy = nodeAffinityPolicy
            self.nodeTaintsPolicy = nodeTaintsPolicy
        }
    }
}
