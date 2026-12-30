import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StoragemigrationV1beta1StorageVersionMigration: Hashable, Sendable, JSON.Coded {
        public var spec: Kubernetes.StoragemigrationV1beta1StorageVersionMigrationSpec
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        public var status: Kubernetes.StoragemigrationV1beta1StorageVersionMigrationStatus?

        public init(
            spec: Kubernetes.StoragemigrationV1beta1StorageVersionMigrationSpec,
            apiVersion: String? = nil,
            kind: String? = nil,
            metadata: Kubernetes.MetaV1ObjectMeta? = nil,
            status: Kubernetes.StoragemigrationV1beta1StorageVersionMigrationStatus? = nil
        ) {
            self.spec = spec
            self.apiVersion = apiVersion
            self.kind = kind
            self.metadata = metadata
            self.status = status
        }
    }
}
