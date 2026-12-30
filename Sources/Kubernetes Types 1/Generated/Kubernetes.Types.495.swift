import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1ClusterTrustBundleProjection: Hashable, Sendable, JSON.Coded {
        public var path: String
        @Named("labelSelector")
        public var labelSelector: Kubernetes.MetaV1LabelSelector?
        public var name: String?
        public var optional: Bool?
        @Named("signerName")
        public var signerName: String?
        public var user: Int64?

        public init(path: String, labelSelector: Kubernetes.MetaV1LabelSelector? = nil, name: String? = nil, optional: Bool? = nil, signerName: String? = nil, user: Int64? = nil) {
            self.path = path
            self.labelSelector = labelSelector
            self.name = name
            self.optional = optional
            self.signerName = signerName
            self.user = user
        }
    }
}
