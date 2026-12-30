import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1ConfigMapVolumeSource: Hashable, Sendable, JSON.Coded {
        @Named("defaultMode")
        public var defaultMode: Int32?
        @Named("defaultUser")
        public var defaultUser: Int64?
        public var items: [Kubernetes.CoreV1KeyToPath]?
        public var name: String?
        public var optional: Bool?

        public init(defaultMode: Int32? = nil, defaultUser: Int64? = nil, items: [Kubernetes.CoreV1KeyToPath]? = nil, name: String? = nil, optional: Bool? = nil) {
            self.defaultMode = defaultMode
            self.defaultUser = defaultUser
            self.items = items
            self.name = name
            self.optional = optional
        }
    }
}
