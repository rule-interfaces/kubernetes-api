import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1CSIPersistentVolumeSource: Hashable, Sendable, JSON.Coded {
        public var driver: String
        @Named("volumeHandle")
        public var volumeHandle: String
        @Named("controllerExpandSecretRef")
        public var controllerExpandSecretRef: Kubernetes.CoreV1SecretReference?
        @Named("controllerPublishSecretRef")
        public var controllerPublishSecretRef: Kubernetes.CoreV1SecretReference?
        @Named("fsType")
        public var fsType: String?
        @Named("nodeExpandSecretRef")
        public var nodeExpandSecretRef: Kubernetes.CoreV1SecretReference?
        @Named("nodePublishSecretRef")
        public var nodePublishSecretRef: Kubernetes.CoreV1SecretReference?
        @Named("nodeStageSecretRef")
        public var nodeStageSecretRef: Kubernetes.CoreV1SecretReference?
        @Named("readOnly")
        public var readOnly: Bool?
        @Named("volumeAttributes")
        public var volumeAttributes: [String: String]?

        public init(
            driver: String,
            volumeHandle: String,
            controllerExpandSecretRef: Kubernetes.CoreV1SecretReference? = nil,
            controllerPublishSecretRef: Kubernetes.CoreV1SecretReference? = nil,
            fsType: String? = nil,
            nodeExpandSecretRef: Kubernetes.CoreV1SecretReference? = nil,
            nodePublishSecretRef: Kubernetes.CoreV1SecretReference? = nil,
            nodeStageSecretRef: Kubernetes.CoreV1SecretReference? = nil,
            readOnly: Bool? = nil,
            volumeAttributes: [String: String]? = nil
        ) {
            self.driver = driver
            self.volumeHandle = volumeHandle
            self.controllerExpandSecretRef = controllerExpandSecretRef
            self.controllerPublishSecretRef = controllerPublishSecretRef
            self.fsType = fsType
            self.nodeExpandSecretRef = nodeExpandSecretRef
            self.nodePublishSecretRef = nodePublishSecretRef
            self.nodeStageSecretRef = nodeStageSecretRef
            self.readOnly = readOnly
            self.volumeAttributes = volumeAttributes
        }
    }
}
