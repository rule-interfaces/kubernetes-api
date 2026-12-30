import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1DownwardAPIVolumeFile: Hashable, Sendable, JSON.Coded {
        public var path: String
        @Named("fieldRef")
        public var fieldRef: Kubernetes.CoreV1ObjectFieldSelector?
        public var mode: Int32?
        @Named("resourceFieldRef")
        public var resourceFieldRef: Kubernetes.CoreV1ResourceFieldSelector?
        public var user: Int64?

        public init(path: String, fieldRef: Kubernetes.CoreV1ObjectFieldSelector? = nil, mode: Int32? = nil, resourceFieldRef: Kubernetes.CoreV1ResourceFieldSelector? = nil, user: Int64? = nil) {
            self.path = path
            self.fieldRef = fieldRef
            self.mode = mode
            self.resourceFieldRef = resourceFieldRef
            self.user = user
        }
    }
}
