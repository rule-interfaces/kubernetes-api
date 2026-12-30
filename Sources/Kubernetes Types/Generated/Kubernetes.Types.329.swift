import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1ProjectedVolumeSource: Hashable, Sendable, JSON.Coded {
        @Named("defaultMode")
        public var defaultMode: Int32?
        @Named("defaultUser")
        public var defaultUser: Int64?
        public var sources: [Kubernetes.CoreV1VolumeProjection]?

        public init(defaultMode: Int32? = nil, defaultUser: Int64? = nil, sources: [Kubernetes.CoreV1VolumeProjection]? = nil) {
            self.defaultMode = defaultMode
            self.defaultUser = defaultUser
            self.sources = sources
        }
    }
}
