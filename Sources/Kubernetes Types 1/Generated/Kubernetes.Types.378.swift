import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppsV1RollingUpdateStatefulSetStrategy: Hashable, Sendable, JSON.Coded {
        @Named("maxUnavailable")
        public var maxUnavailable: Kubernetes.IntOrString?
        public var partition: Int32?

        public init(maxUnavailable: Kubernetes.IntOrString? = nil, partition: Int32? = nil) {
            self.maxUnavailable = maxUnavailable
            self.partition = partition
        }
    }
}
