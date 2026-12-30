import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiextensionsV1CustomResourceSubresourceScale: Hashable, Sendable, JSON.Coded {
        @Named("specReplicasPath")
        public var specReplicasPath: String
        @Named("statusReplicasPath")
        public var statusReplicasPath: String
        @Named("labelSelectorPath")
        public var labelSelectorPath: String?

        public init(specReplicasPath: String, statusReplicasPath: String, labelSelectorPath: String? = nil) {
            self.specReplicasPath = specReplicasPath
            self.statusReplicasPath = statusReplicasPath
            self.labelSelectorPath = labelSelectorPath
        }
    }
}
