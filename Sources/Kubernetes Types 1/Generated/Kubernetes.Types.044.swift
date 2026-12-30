import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppsV1DaemonSetStatus: Hashable, Sendable, JSON.Coded {
        @Named("currentNumberScheduled")
        public var currentNumberScheduled: Int32
        @Named("desiredNumberScheduled")
        public var desiredNumberScheduled: Int32
        @Named("numberMisscheduled")
        public var numberMisscheduled: Int32
        @Named("numberReady")
        public var numberReady: Int32
        @Named("collisionCount")
        public var collisionCount: Int32?
        public var conditions: [Kubernetes.AppsV1DaemonSetCondition]?
        @Named("numberAvailable")
        public var numberAvailable: Int32?
        @Named("numberUnavailable")
        public var numberUnavailable: Int32?
        @Named("observedGeneration")
        public var observedGeneration: Int64?
        @Named("updatedNumberScheduled")
        public var updatedNumberScheduled: Int32?

        public init(
            currentNumberScheduled: Int32,
            desiredNumberScheduled: Int32,
            numberMisscheduled: Int32,
            numberReady: Int32,
            collisionCount: Int32? = nil,
            conditions: [Kubernetes.AppsV1DaemonSetCondition]? = nil,
            numberAvailable: Int32? = nil,
            numberUnavailable: Int32? = nil,
            observedGeneration: Int64? = nil,
            updatedNumberScheduled: Int32? = nil
        ) {
            self.currentNumberScheduled = currentNumberScheduled
            self.desiredNumberScheduled = desiredNumberScheduled
            self.numberMisscheduled = numberMisscheduled
            self.numberReady = numberReady
            self.collisionCount = collisionCount
            self.conditions = conditions
            self.numberAvailable = numberAvailable
            self.numberUnavailable = numberUnavailable
            self.observedGeneration = observedGeneration
            self.updatedNumberScheduled = updatedNumberScheduled
        }
    }
}
