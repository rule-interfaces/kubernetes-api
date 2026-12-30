import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoragemigrationV1beta1StorageVersionMigrationStatus: Hashable, Sendable, JSON.Coded {
        public var conditions: [Kubernetes.MetaV1Condition]?
        @Named("resourceVersion")
        public var resourceVersion: String?

        public init(conditions: [Kubernetes.MetaV1Condition]? = nil, resourceVersion: String? = nil) {
            self.conditions = conditions
            self.resourceVersion = resourceVersion
        }
    }
}
