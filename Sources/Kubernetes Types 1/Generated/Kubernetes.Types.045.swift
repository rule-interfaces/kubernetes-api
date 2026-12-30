import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppsV1DeploymentStatus: Hashable, Sendable, JSON.Coded {
        @Named("availableReplicas")
        public var availableReplicas: Int32?
        @Named("collisionCount")
        public var collisionCount: Int32?
        public var conditions: [Kubernetes.AppsV1DeploymentCondition]?
        @Named("observedGeneration")
        public var observedGeneration: Int64?
        @Named("readyReplicas")
        public var readyReplicas: Int32?
        public var replicas: Int32?
        @Named("terminatingReplicas")
        public var terminatingReplicas: Int32?
        @Named("unavailableReplicas")
        public var unavailableReplicas: Int32?
        @Named("updatedReplicas")
        public var updatedReplicas: Int32?

        public init(
            availableReplicas: Int32? = nil,
            collisionCount: Int32? = nil,
            conditions: [Kubernetes.AppsV1DeploymentCondition]? = nil,
            observedGeneration: Int64? = nil,
            readyReplicas: Int32? = nil,
            replicas: Int32? = nil,
            terminatingReplicas: Int32? = nil,
            unavailableReplicas: Int32? = nil,
            updatedReplicas: Int32? = nil
        ) {
            self.availableReplicas = availableReplicas
            self.collisionCount = collisionCount
            self.conditions = conditions
            self.observedGeneration = observedGeneration
            self.readyReplicas = readyReplicas
            self.replicas = replicas
            self.terminatingReplicas = terminatingReplicas
            self.unavailableReplicas = unavailableReplicas
            self.updatedReplicas = updatedReplicas
        }
    }
}
