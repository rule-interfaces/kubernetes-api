import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1ScaleIOPersistentVolumeSource: Hashable, Sendable, JSON.Coded {
        public var gateway: String
        public var system: String
        @Named("fsType")
        public var fsType: String?
        @Named("protectionDomain")
        public var protectionDomain: String?
        @Named("readOnly")
        public var readOnly: Bool?
        @Named("secretRef")
        public var secretRef: Kubernetes.CoreV1SecretReference?
        @Named("sslEnabled")
        public var sslEnabled: Bool?
        @Named("storageMode")
        public var storageMode: String?
        @Named("storagePool")
        public var storagePool: String?
        @Named("volumeName")
        public var volumeName: String?

        public init(
            gateway: String,
            system: String,
            fsType: String? = nil,
            protectionDomain: String? = nil,
            readOnly: Bool? = nil,
            secretRef: Kubernetes.CoreV1SecretReference? = nil,
            sslEnabled: Bool? = nil,
            storageMode: String? = nil,
            storagePool: String? = nil,
            volumeName: String? = nil
        ) {
            self.gateway = gateway
            self.system = system
            self.fsType = fsType
            self.protectionDomain = protectionDomain
            self.readOnly = readOnly
            self.secretRef = secretRef
            self.sslEnabled = sslEnabled
            self.storageMode = storageMode
            self.storagePool = storagePool
            self.volumeName = volumeName
        }
    }
}
