public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import Kubernetes_Contracts_10
public import Kubernetes_Types_1

extension Kubernetes.Path.Core.V1 {
    public struct PersistentVolume: Sendable {
        package let contract: KubernetesContracts.API
        package let name: String
    }
}

extension Kubernetes.Path.Core.V1 {
    public func persistentVolume(_ name: String) -> Kubernetes.Path.Core.V1.PersistentVolume { .init(contract: contract, name: name) }
}

extension Kubernetes.Path.Core.V1.PersistentVolume {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.CoreV1PersistentVolume {
        try await self.contract.core.v1.persistentVolumes.get(name: self.name, KubernetesContracts10.Core.V1.PersistentVolumes.Request.GetQuery(pretty: pretty))
    }

    public func replace(
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        spec: Kubernetes.CoreV1PersistentVolumeSpec? = nil,
        status: Kubernetes.CoreV1PersistentVolumeStatus? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.CoreV1PersistentVolume {
        try await self.contract.core.v1.persistentVolumes.replace(
            name: self.name,
            KubernetesContracts10.Core.V1.PersistentVolumes.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts10.Core.V1.PersistentVolumes.Request.Replace(apiVersion: apiVersion, kind: kind, metadata: metadata, spec: spec, status: status)
        ).body
    }

    public func patch(_ query: KubernetesContracts10.Core.V1.PersistentVolumes.Request.PatchQuery, _ request: HTTP.Body.Media) async throws(Kubernetes.Failure) -> Kubernetes.CoreV1PersistentVolume {
        try await self.contract.core.v1.persistentVolumes.patch(name: self.name, query, request).body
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.CoreV1PersistentVolume {
        try await self.contract.core.v1.persistentVolumes.delete(
            name: self.name,
            KubernetesContracts10.Core.V1.PersistentVolumes.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts10.Core.V1.PersistentVolumes.Request.Delete(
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
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        spec: Kubernetes.CoreV1PersistentVolumeSpec? = nil,
        status: Kubernetes.CoreV1PersistentVolumeStatus? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CoreV1PersistentVolume> {
        try await self.contract.core.v1.persistentVolumes.replace(
            name: self.name,
            KubernetesContracts10.Core.V1.PersistentVolumes.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts10.Core.V1.PersistentVolumes.Request.Replace(apiVersion: apiVersion, kind: kind, metadata: metadata, spec: spec, status: status)
        )
    }

    public func patchReply(
        _ query: KubernetesContracts10.Core.V1.PersistentVolumes.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CoreV1PersistentVolume> {
        try await self.contract.core.v1.persistentVolumes.patch(name: self.name, query, request)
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
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CoreV1PersistentVolume> {
        try await self.contract.core.v1.persistentVolumes.delete(
            name: self.name,
            KubernetesContracts10.Core.V1.PersistentVolumes.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts10.Core.V1.PersistentVolumes.Request.Delete(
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
