import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppsV1StatefulSetStatus: Hashable, Sendable, JSON.Coded {
        public var replicas: Int32
        @Named("availableReplicas")
        public var availableReplicas: Int32?
        @Named("collisionCount")
        public var collisionCount: Int32?
        public var conditions: [Kubernetes.AppsV1StatefulSetCondition]?
        @Named("currentReplicas")
        public var currentReplicas: Int32?
        @Named("currentRevision")
        public var currentRevision: String?
        @Named("observedGeneration")
        public var observedGeneration: Int64?
        @Named("readyReplicas")
        public var readyReplicas: Int32?
        @Named("updateRevision")
        public var updateRevision: String?
        @Named("updatedReplicas")
        public var updatedReplicas: Int32?

        public init(
            replicas: Int32,
            availableReplicas: Int32? = nil,
            collisionCount: Int32? = nil,
            conditions: [Kubernetes.AppsV1StatefulSetCondition]? = nil,
            currentReplicas: Int32? = nil,
            currentRevision: String? = nil,
            observedGeneration: Int64? = nil,
            readyReplicas: Int32? = nil,
            updateRevision: String? = nil,
            updatedReplicas: Int32? = nil
        ) {
            self.replicas = replicas
            self.availableReplicas = availableReplicas
            self.collisionCount = collisionCount
            self.conditions = conditions
            self.currentReplicas = currentReplicas
            self.currentRevision = currentRevision
            self.observedGeneration = observedGeneration
            self.readyReplicas = readyReplicas
            self.updateRevision = updateRevision
            self.updatedReplicas = updatedReplicas
        }
    }
}
