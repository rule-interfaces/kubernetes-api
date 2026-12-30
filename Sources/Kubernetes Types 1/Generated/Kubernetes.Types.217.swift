import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppsV1DaemonSetUpdateStrategy: Hashable, Sendable, JSON.Coded {
        @Named("rollingUpdate")
        public var rollingUpdate: Kubernetes.AppsV1RollingUpdateDaemonSet?
        public var type: String?

        public init(rollingUpdate: Kubernetes.AppsV1RollingUpdateDaemonSet? = nil, type: String? = nil) {
            self.rollingUpdate = rollingUpdate
            self.type = type
        }
    }
}
