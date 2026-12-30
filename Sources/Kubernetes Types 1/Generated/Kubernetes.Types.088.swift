import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LifecycleV1alpha1EvictionStatus: Hashable, Sendable, JSON.Coded {
        public var conditions: [Kubernetes.MetaV1Condition]?
        @Named("observedGeneration")
        public var observedGeneration: Int64?
        public var requesters: [Kubernetes.LifecycleV1alpha1Requester]?
        public var responders: [Kubernetes.LifecycleV1alpha1ResponderStatus]?
        @Named("targetResponders")
        public var targetResponders: [Kubernetes.LifecycleV1alpha1TargetResponder]?

        public init(
            conditions: [Kubernetes.MetaV1Condition]? = nil,
            observedGeneration: Int64? = nil,
            requesters: [Kubernetes.LifecycleV1alpha1Requester]? = nil,
            responders: [Kubernetes.LifecycleV1alpha1ResponderStatus]? = nil,
            targetResponders: [Kubernetes.LifecycleV1alpha1TargetResponder]? = nil
        ) {
            self.conditions = conditions
            self.observedGeneration = observedGeneration
            self.requesters = requesters
            self.responders = responders
            self.targetResponders = targetResponders
        }
    }
}
