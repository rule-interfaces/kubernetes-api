import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1CSIVolumeSource: Hashable, Sendable, JSON.Coded {
        public var driver: String
        @Named("fsType")
        public var fsType: String?
        @Named("nodePublishSecretRef")
        public var nodePublishSecretRef: Kubernetes.CoreV1LocalObjectReference?
        @Named("readOnly")
        public var readOnly: Bool?
        @Named("volumeAttributes")
        public var volumeAttributes: [String: String]?

        public init(driver: String, fsType: String? = nil, nodePublishSecretRef: Kubernetes.CoreV1LocalObjectReference? = nil, readOnly: Bool? = nil, volumeAttributes: [String: String]? = nil) {
            self.driver = driver
            self.fsType = fsType
            self.nodePublishSecretRef = nodePublishSecretRef
            self.readOnly = readOnly
            self.volumeAttributes = volumeAttributes
        }
    }
}
