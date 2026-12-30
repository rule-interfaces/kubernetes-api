import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1RBDVolumeSource: Hashable, Sendable, JSON.Coded {
        public var image: String
        public var monitors: [String]
        @Named("fsType")
        public var fsType: String?
        public var keyring: String?
        public var pool: String?
        @Named("readOnly")
        public var readOnly: Bool?
        @Named("secretRef")
        public var secretRef: Kubernetes.CoreV1LocalObjectReference?
        public var user: String?

        public init(
            image: String,
            monitors: [String],
            fsType: String? = nil,
            keyring: String? = nil,
            pool: String? = nil,
            readOnly: Bool? = nil,
            secretRef: Kubernetes.CoreV1LocalObjectReference? = nil,
            user: String? = nil
        ) {
            self.image = image
            self.monitors = monitors
            self.fsType = fsType
            self.keyring = keyring
            self.pool = pool
            self.readOnly = readOnly
            self.secretRef = secretRef
            self.user = user
        }
    }
}
