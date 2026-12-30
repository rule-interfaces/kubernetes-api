public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PolicyV1PodDisruptionBudgetStatus: Hashable, Sendable, JSON.Coded {
        public var conditions: [Kubernetes.MetaV1Condition]?
        @Named("currentHealthy")
        public var currentHealthy: Int32?
        @Named("desiredHealthy")
        public var desiredHealthy: Int32?
        @Named("disruptedPods")
        public var disruptedPods: [String: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        @Named("disruptionsAllowed")
        public var disruptionsAllowed: Int32?
        @Named("expectedPods")
        public var expectedPods: Int32?
        @Named("observedGeneration")
        public var observedGeneration: Int64?

        public init(
            conditions: [Kubernetes.MetaV1Condition]? = nil,
            currentHealthy: Int32? = nil,
            desiredHealthy: Int32? = nil,
            disruptedPods: [String: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            disruptionsAllowed: Int32? = nil,
            expectedPods: Int32? = nil,
            observedGeneration: Int64? = nil
        ) {
            self.conditions = conditions
            self.currentHealthy = currentHealthy
            self.desiredHealthy = desiredHealthy
            self.disruptedPods = disruptedPods
            self.disruptionsAllowed = disruptionsAllowed
            self.expectedPods = expectedPods
            self.observedGeneration = observedGeneration
        }
    }
}
