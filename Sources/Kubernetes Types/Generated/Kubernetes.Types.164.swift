public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LifecycleV1alpha1EvictionSpec: Hashable, Sendable, JSON.Coded {
        public var target: Kubernetes.LifecycleV1alpha1EvictionTarget

        public init(target: Kubernetes.LifecycleV1alpha1EvictionTarget) {
            self.target = target
        }
    }
}
