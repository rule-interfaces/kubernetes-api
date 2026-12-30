public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LifecycleV1alpha1EvictionRequestSpec: Hashable, Sendable, JSON.Coded {
        public var intent: String
        public var requester: String
        public var target: Kubernetes.LifecycleV1alpha1EvictionRequestTarget

        public init(intent: String, requester: String, target: Kubernetes.LifecycleV1alpha1EvictionRequestTarget) {
            self.intent = intent
            self.requester = requester
            self.target = target
        }
    }
}
