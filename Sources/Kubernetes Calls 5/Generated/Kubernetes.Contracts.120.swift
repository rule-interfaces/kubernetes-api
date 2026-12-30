public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
public import Kubernetes_Contracts_9
public import Kubernetes_Types_1

extension Kubernetes.Path.Storage.V1 {
    public struct VolumeAttributesClass: Sendable {
        package let contract: KubernetesContracts.API
        package let name: String
    }
}

extension Kubernetes.Path.Storage.V1 {
    public func volumeAttributesClass(_ name: String) -> Kubernetes.Path.Storage.V1.VolumeAttributesClass { .init(contract: contract, name: name) }
}

extension Kubernetes.Path.Storage.V1.VolumeAttributesClass {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.StorageV1VolumeAttributesClass {
        try await self.contract.storage.v1.volumeAttributesClasses.get(name: self.name, KubernetesContracts9.Storage.V1.VolumeAttributesClasses.Request.GetQuery(pretty: pretty))
    }

    public func replace(
        driverName: String,
        parameters: [String: String],
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.StorageV1VolumeAttributesClass {
        try await self.contract.storage.v1.volumeAttributesClasses.replace(
            name: self.name,
            KubernetesContracts9.Storage.V1.VolumeAttributesClasses.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts9.Storage.V1.VolumeAttributesClasses.Request.Replace(driverName: driverName, parameters: parameters, apiVersion: apiVersion, kind: kind, metadata: metadata)
        ).body
    }

    public func patch(
        _ query: KubernetesContracts9.Storage.V1.VolumeAttributesClasses.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> Kubernetes.StorageV1VolumeAttributesClass {
        try await self.contract.storage.v1.volumeAttributesClasses.patch(name: self.name, query, request).body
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.StorageV1VolumeAttributesClass {
        try await self.contract.storage.v1.volumeAttributesClasses.delete(
            name: self.name,
            KubernetesContracts9.Storage.V1.VolumeAttributesClasses.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts9.Storage.V1.VolumeAttributesClasses.Request.Delete(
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
        driverName: String,
        parameters: [String: String],
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.StorageV1VolumeAttributesClass> {
        try await self.contract.storage.v1.volumeAttributesClasses.replace(
            name: self.name,
            KubernetesContracts9.Storage.V1.VolumeAttributesClasses.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts9.Storage.V1.VolumeAttributesClasses.Request.Replace(driverName: driverName, parameters: parameters, apiVersion: apiVersion, kind: kind, metadata: metadata)
        )
    }

    public func patchReply(
        _ query: KubernetesContracts9.Storage.V1.VolumeAttributesClasses.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.StorageV1VolumeAttributesClass> {
        try await self.contract.storage.v1.volumeAttributesClasses.patch(name: self.name, query, request)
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
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.StorageV1VolumeAttributesClass> {
        try await self.contract.storage.v1.volumeAttributesClasses.delete(
            name: self.name,
            KubernetesContracts9.Storage.V1.VolumeAttributesClasses.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts9.Storage.V1.VolumeAttributesClasses.Request.Delete(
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
