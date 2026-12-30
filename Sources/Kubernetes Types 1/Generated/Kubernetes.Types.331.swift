import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1DownwardAPIVolumeSource: Hashable, Sendable, JSON.Coded {
        @Named("defaultMode")
        public var defaultMode: Int32?
        @Named("defaultUser")
        public var defaultUser: Int64?
        public var items: [Kubernetes.CoreV1DownwardAPIVolumeFile]?

        public init(defaultMode: Int32? = nil, defaultUser: Int64? = nil, items: [Kubernetes.CoreV1DownwardAPIVolumeFile]? = nil) {
            self.defaultMode = defaultMode
            self.defaultUser = defaultUser
            self.items = items
        }
    }
}
