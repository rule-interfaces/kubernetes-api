public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LifecycleV1alpha1EvictionTarget: Hashable, Sendable, JSON.Coded {
        public var pod: Kubernetes.LifecycleV1alpha1EvictionPodReference?

        public init(pod: Kubernetes.LifecycleV1alpha1EvictionPodReference? = nil) {
            self.pod = pod
        }
    }
}
