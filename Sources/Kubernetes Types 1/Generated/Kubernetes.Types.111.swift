import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StorageV1VolumeAttachmentStatus: Hashable, Sendable, JSON.Coded {
        @Named("attachError")
        public var attachError: Kubernetes.StorageV1VolumeError?
        public var attached: Bool?
        @Named("attachmentMetadata")
        public var attachmentMetadata: [String: String]?
        @Named("detachError")
        public var detachError: Kubernetes.StorageV1VolumeError?

        public init(attachError: Kubernetes.StorageV1VolumeError? = nil, attached: Bool? = nil, attachmentMetadata: [String: String]? = nil, detachError: Kubernetes.StorageV1VolumeError? = nil) {
            self.attachError = attachError
            self.attached = attached
            self.attachmentMetadata = attachmentMetadata
            self.detachError = detachError
        }
    }
}
