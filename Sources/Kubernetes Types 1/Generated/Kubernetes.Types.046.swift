import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppsV1ReplicaSetStatus: Hashable, Sendable, JSON.Coded {
        public var replicas: Int32
        @Named("availableReplicas")
        public var availableReplicas: Int32?
        public var conditions: [Kubernetes.AppsV1ReplicaSetCondition]?
        @Named("fullyLabeledReplicas")
        public var fullyLabeledReplicas: Int32?
        @Named("observedGeneration")
        public var observedGeneration: Int64?
        @Named("readyReplicas")
        public var readyReplicas: Int32?
        @Named("terminatingReplicas")
        public var terminatingReplicas: Int32?

        public init(
            replicas: Int32,
            availableReplicas: Int32? = nil,
            conditions: [Kubernetes.AppsV1ReplicaSetCondition]? = nil,
            fullyLabeledReplicas: Int32? = nil,
            observedGeneration: Int64? = nil,
            readyReplicas: Int32? = nil,
            terminatingReplicas: Int32? = nil
        ) {
            self.replicas = replicas
            self.availableReplicas = availableReplicas
            self.conditions = conditions
            self.fullyLabeledReplicas = fullyLabeledReplicas
            self.observedGeneration = observedGeneration
            self.readyReplicas = readyReplicas
            self.terminatingReplicas = terminatingReplicas
        }
    }
}
