public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import JSON
public import Kubernetes_Calls_1
public import Kubernetes_Contracts_6
public import Kubernetes_Types_1

extension Kubernetes.Path.InternalApiserver.V1alpha1 {
    public struct StorageVersion: Sendable {
        package let contract: KubernetesContracts.API
        package let name: String
    }
}

extension Kubernetes.Path.InternalApiserver.V1alpha1 {
    public func storageVersion(_ name: String) -> Kubernetes.Path.InternalApiserver.V1alpha1.StorageVersion { .init(contract: contract, name: name) }
}

extension Kubernetes.Path.InternalApiserver.V1alpha1.StorageVersion {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.ApiserverinternalV1alpha1StorageVersion {
        try await self.contract.internalApiserver.v1alpha1.storageVersions.get(name: self.name, KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Request.GetQuery(pretty: pretty))
    }

    public func replace(
        metadata: Kubernetes.MetaV1ObjectMeta,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        spec: JSON? = nil,
        status: Kubernetes.ApiserverinternalV1alpha1StorageVersionStatus? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.ApiserverinternalV1alpha1StorageVersion {
        try await self.contract.internalApiserver.v1alpha1.storageVersions.replace(
            name: self.name,
            KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Request.Replace(metadata: metadata, apiVersion: apiVersion, kind: kind, spec: spec, status: status)
        ).body
    }

    public func patch(
        _ query: KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> Kubernetes.ApiserverinternalV1alpha1StorageVersion {
        try await self.contract.internalApiserver.v1alpha1.storageVersions.patch(name: self.name, query, request).body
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.ApiserverinternalV1alpha1StorageVersionDeletion {
        try await self.contract.internalApiserver.v1alpha1.storageVersions.delete(
            name: self.name,
            KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Request.Delete(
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
        metadata: Kubernetes.MetaV1ObjectMeta,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        spec: JSON? = nil,
        status: Kubernetes.ApiserverinternalV1alpha1StorageVersionStatus? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.ApiserverinternalV1alpha1StorageVersion> {
        try await self.contract.internalApiserver.v1alpha1.storageVersions.replace(
            name: self.name,
            KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Request.Replace(metadata: metadata, apiVersion: apiVersion, kind: kind, spec: spec, status: status)
        )
    }

    public func patchReply(
        _ query: KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.ApiserverinternalV1alpha1StorageVersion> {
        try await self.contract.internalApiserver.v1alpha1.storageVersions.patch(name: self.name, query, request)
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
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.ApiserverinternalV1alpha1StorageVersionDeletion> {
        try await self.contract.internalApiserver.v1alpha1.storageVersions.delete(
            name: self.name,
            KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Request.Delete(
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
