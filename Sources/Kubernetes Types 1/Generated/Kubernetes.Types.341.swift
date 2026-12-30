import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1SecretVolumeSource: Hashable, Sendable, JSON.Coded {
        @Named("defaultMode")
        public var defaultMode: Int32?
        @Named("defaultUser")
        public var defaultUser: Int64?
        public var items: [Kubernetes.CoreV1KeyToPath]?
        public var optional: Bool?
        @Named("secretName")
        public var secretName: String?

        public init(defaultMode: Int32? = nil, defaultUser: Int64? = nil, items: [Kubernetes.CoreV1KeyToPath]? = nil, optional: Bool? = nil, secretName: String? = nil) {
            self.defaultMode = defaultMode
            self.defaultUser = defaultUser
            self.items = items
            self.optional = optional
            self.secretName = secretName
        }
    }
}
