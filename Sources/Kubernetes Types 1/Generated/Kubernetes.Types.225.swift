import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppsV1StatefulSetUpdateStrategy: Hashable, Sendable, JSON.Coded {
        @Named("rollingUpdate")
        public var rollingUpdate: Kubernetes.AppsV1RollingUpdateStatefulSetStrategy?
        public var type: String?

        public init(rollingUpdate: Kubernetes.AppsV1RollingUpdateStatefulSetStrategy? = nil, type: String? = nil) {
            self.rollingUpdate = rollingUpdate
            self.type = type
        }
    }
}
