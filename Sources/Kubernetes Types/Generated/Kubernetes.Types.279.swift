import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StorageV1VolumeAttachmentSpec: Hashable, Sendable, JSON.Coded {
        public var attacher: String
        @Named("nodeName")
        public var nodeName: String
        public var source: Kubernetes.StorageV1VolumeAttachmentSource

        @inline(never)
        public init(attacher: String, nodeName: String, source: Kubernetes.StorageV1VolumeAttachmentSource) {
            self.attacher = attacher
            self.nodeName = nodeName
            self.source = source
        }
    }
}
