public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LifecycleV1alpha1EvictionRequestTarget: Hashable, Sendable, JSON.Coded {
        public var pod: Kubernetes.LifecycleV1alpha1EvictionRequestPodReference?

        public init(pod: Kubernetes.LifecycleV1alpha1EvictionRequestPodReference? = nil) {
            self.pod = pod
        }
    }
}
