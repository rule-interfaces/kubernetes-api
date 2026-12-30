import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1FlexPersistentVolumeSource: Hashable, Sendable, JSON.Coded {
        public var driver: String
        @Named("fsType")
        public var fsType: String?
        public var options: [String: String]?
        @Named("readOnly")
        public var readOnly: Bool?
        @Named("secretRef")
        public var secretRef: Kubernetes.CoreV1SecretReference?

        public init(driver: String, fsType: String? = nil, options: [String: String]? = nil, readOnly: Bool? = nil, secretRef: Kubernetes.CoreV1SecretReference? = nil) {
            self.driver = driver
            self.fsType = fsType
            self.options = options
            self.readOnly = readOnly
            self.secretRef = secretRef
        }
    }
}
