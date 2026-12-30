import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppsV1RollingUpdateDeployment: Hashable, Sendable, JSON.Coded {
        @Named("maxSurge")
        public var maxSurge: Kubernetes.IntOrString?
        @Named("maxUnavailable")
        public var maxUnavailable: Kubernetes.IntOrString?

        public init(maxSurge: Kubernetes.IntOrString? = nil, maxUnavailable: Kubernetes.IntOrString? = nil) {
            self.maxSurge = maxSurge
            self.maxUnavailable = maxUnavailable
        }
    }
}
