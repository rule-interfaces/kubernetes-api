import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1CephFSVolumeSource: Hashable, Sendable, JSON.Coded {
        public var monitors: [String]
        public var path: String?
        @Named("readOnly")
        public var readOnly: Bool?
        @Named("secretFile")
        public var secretFile: String?
        @Named("secretRef")
        public var secretRef: Kubernetes.CoreV1LocalObjectReference?
        public var user: String?

        public init(monitors: [String], path: String? = nil, readOnly: Bool? = nil, secretFile: String? = nil, secretRef: Kubernetes.CoreV1LocalObjectReference? = nil, user: String? = nil) {
            self.monitors = monitors
            self.path = path
            self.readOnly = readOnly
            self.secretFile = secretFile
            self.secretRef = secretRef
            self.user = user
        }
    }
}
