import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StorageV1StorageHealth: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("healthConditions")
        public var healthConditions: [Kubernetes.StorageV1StorageHealthCondition]?

        public init(name: String, healthConditions: [Kubernetes.StorageV1StorageHealthCondition]? = nil) {
            self.name = name
            self.healthConditions = healthConditions
        }
    }
}
