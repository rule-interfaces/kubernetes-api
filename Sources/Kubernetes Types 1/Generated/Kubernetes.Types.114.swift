public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoragemigrationV1beta1StorageVersionMigrationSpec: Hashable, Sendable, JSON.Coded {
        public var resource: Kubernetes.MetaV1GroupResource

        public init(resource: Kubernetes.MetaV1GroupResource) {
            self.resource = resource
        }
    }
}
