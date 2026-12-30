public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
public import Kubernetes_Contracts_9
public import Kubernetes_Types_1

extension Kubernetes.Path.Storagemigration.V1beta1 {
    public struct StorageVersionMigration: Sendable {
        package let contract: KubernetesContracts.API
        package let name: String
    }
}

extension Kubernetes.Path.Storagemigration.V1beta1 {
    public func storageVersionMigration(_ name: String) -> Kubernetes.Path.Storagemigration.V1beta1.StorageVersionMigration { .init(contract: contract, name: name) }
}

extension Kubernetes.Path.Storagemigration.V1beta1.StorageVersionMigration {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.StoragemigrationV1beta1StorageVersionMigration {
        try await self.contract.storagemigration.v1beta1.storageVersionMigrations.get(
            name: self.name,
            KubernetesContracts9.Storagemigration.V1beta1.StorageVersionMigrations.Request.GetQuery(pretty: pretty)
        )
    }

    public func replace(
        spec: Kubernetes.StoragemigrationV1beta1StorageVersionMigrationSpec,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        status: Kubernetes.StoragemigrationV1beta1StorageVersionMigrationStatus? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.StoragemigrationV1beta1StorageVersionMigration {
        try await self.contract.storagemigration.v1beta1.storageVersionMigrations.replace(
            name: self.name,
            KubernetesContracts9.Storagemigration.V1beta1.StorageVersionMigrations.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts9.Storagemigration.V1beta1.StorageVersionMigrations.Request.Replace(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata, status: status)
        ).body
    }

    public func patch(
        _ query: KubernetesContracts9.Storagemigration.V1beta1.StorageVersionMigrations.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> Kubernetes.StoragemigrationV1beta1StorageVersionMigration {
        try await self.contract.storagemigration.v1beta1.storageVersionMigrations.patch(name: self.name, query, request).body
    }

    public func delete(
        pretty: String? = nil,
        apiVersion: String? = nil,
        dryRun: [String]? = nil,
        gracePeriodSeconds: Int64? = nil,
        ignoreStoreReadErrorWithClusterBreakingPotential: Bool? = nil,
        kind: String? = nil,
        orphanDependents: Bool? = nil,
        preconditions: Kubernetes.MetaV1Preconditions? = nil,
        propagationPolicy: String? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.StoragemigrationV1beta1StorageVersionMigrationDeletion {
        try await self.contract.storagemigration.v1beta1.storageVersionMigrations.delete(
            name: self.name,
            KubernetesContracts9.Storagemigration.V1beta1.StorageVersionMigrations.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts9.Storagemigration.V1beta1.StorageVersionMigrations.Request.Delete(
                apiVersion: apiVersion,
                dryRun: dryRun,
                gracePeriodSeconds: gracePeriodSeconds,
                ignoreStoreReadErrorWithClusterBreakingPotential: ignoreStoreReadErrorWithClusterBreakingPotential,
                kind: kind,
                orphanDependents: orphanDependents,
                preconditions: preconditions,
                propagationPolicy: propagationPolicy
            )
        ).body
    }

    public func replaceReply(
        spec: Kubernetes.StoragemigrationV1beta1StorageVersionMigrationSpec,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        status: Kubernetes.StoragemigrationV1beta1StorageVersionMigrationStatus? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.StoragemigrationV1beta1StorageVersionMigration> {
        try await self.contract.storagemigration.v1beta1.storageVersionMigrations.replace(
            name: self.name,
            KubernetesContracts9.Storagemigration.V1beta1.StorageVersionMigrations.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts9.Storagemigration.V1beta1.StorageVersionMigrations.Request.Replace(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata, status: status)
        )
    }

    public func patchReply(
        _ query: KubernetesContracts9.Storagemigration.V1beta1.StorageVersionMigrations.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.StoragemigrationV1beta1StorageVersionMigration> {
        try await self.contract.storagemigration.v1beta1.storageVersionMigrations.patch(name: self.name, query, request)
    }

    public func deleteReply(
        pretty: String? = nil,
        apiVersion: String? = nil,
        dryRun: [String]? = nil,
        gracePeriodSeconds: Int64? = nil,
        ignoreStoreReadErrorWithClusterBreakingPotential: Bool? = nil,
        kind: String? = nil,
        orphanDependents: Bool? = nil,
        preconditions: Kubernetes.MetaV1Preconditions? = nil,
        propagationPolicy: String? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.StoragemigrationV1beta1StorageVersionMigrationDeletion> {
        try await self.contract.storagemigration.v1beta1.storageVersionMigrations.delete(
            name: self.name,
            KubernetesContracts9.Storagemigration.V1beta1.StorageVersionMigrations.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts9.Storagemigration.V1beta1.StorageVersionMigrations.Request.Delete(
                apiVersion: apiVersion,
                dryRun: dryRun,
                gracePeriodSeconds: gracePeriodSeconds,
                ignoreStoreReadErrorWithClusterBreakingPotential: ignoreStoreReadErrorWithClusterBreakingPotential,
                kind: kind,
                orphanDependents: orphanDependents,
                preconditions: preconditions,
                propagationPolicy: propagationPolicy
            )
        )
    }
}
