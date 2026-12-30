public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
public import Kubernetes_Contracts_9
public import Kubernetes_Types_1

extension Kubernetes.Path.Storage.V1 {
    public struct StorageClass: Sendable {
        package let contract: KubernetesContracts.API
        package let name: String
    }
}

extension Kubernetes.Path.Storage.V1 {
    public func storageClass(_ name: String) -> Kubernetes.Path.Storage.V1.StorageClass { .init(contract: contract, name: name) }
}

extension Kubernetes.Path.Storage.V1.StorageClass {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.StorageV1StorageClass {
        try await self.contract.storage.v1.storageClasses.get(name: self.name, KubernetesContracts9.Storage.V1.StorageClasses.Request.GetQuery(pretty: pretty))
    }

    public func replace(
        provisioner: String,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        allowVolumeExpansion: Bool? = nil,
        allowedTopologies: [Kubernetes.CoreV1TopologySelectorTerm]? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        mountOptions: [String]? = nil,
        parameters: [String: String]? = nil,
        reclaimPolicy: String? = nil,
        volumeBindingMode: String? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.StorageV1StorageClass {
        try await self.contract.storage.v1.storageClasses.replace(
            name: self.name,
            KubernetesContracts9.Storage.V1.StorageClasses.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts9.Storage.V1.StorageClasses.Request.Replace(
                provisioner: provisioner,
                allowVolumeExpansion: allowVolumeExpansion,
                allowedTopologies: allowedTopologies,
                apiVersion: apiVersion,
                kind: kind,
                metadata: metadata,
                mountOptions: mountOptions,
                parameters: parameters,
                reclaimPolicy: reclaimPolicy,
                volumeBindingMode: volumeBindingMode
            )
        ).body
    }

    public func patch(_ query: KubernetesContracts9.Storage.V1.StorageClasses.Request.PatchQuery, _ request: HTTP.Body.Media) async throws(Kubernetes.Failure) -> Kubernetes.StorageV1StorageClass {
        try await self.contract.storage.v1.storageClasses.patch(name: self.name, query, request).body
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.StorageV1StorageClass {
        try await self.contract.storage.v1.storageClasses.delete(
            name: self.name,
            KubernetesContracts9.Storage.V1.StorageClasses.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts9.Storage.V1.StorageClasses.Request.Delete(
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
        provisioner: String,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        allowVolumeExpansion: Bool? = nil,
        allowedTopologies: [Kubernetes.CoreV1TopologySelectorTerm]? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        mountOptions: [String]? = nil,
        parameters: [String: String]? = nil,
        reclaimPolicy: String? = nil,
        volumeBindingMode: String? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.StorageV1StorageClass> {
        try await self.contract.storage.v1.storageClasses.replace(
            name: self.name,
            KubernetesContracts9.Storage.V1.StorageClasses.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts9.Storage.V1.StorageClasses.Request.Replace(
                provisioner: provisioner,
                allowVolumeExpansion: allowVolumeExpansion,
                allowedTopologies: allowedTopologies,
                apiVersion: apiVersion,
                kind: kind,
                metadata: metadata,
                mountOptions: mountOptions,
                parameters: parameters,
                reclaimPolicy: reclaimPolicy,
                volumeBindingMode: volumeBindingMode
            )
        )
    }

    public func patchReply(
        _ query: KubernetesContracts9.Storage.V1.StorageClasses.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.StorageV1StorageClass> {
        try await self.contract.storage.v1.storageClasses.patch(name: self.name, query, request)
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
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.StorageV1StorageClass> {
        try await self.contract.storage.v1.storageClasses.delete(
            name: self.name,
            KubernetesContracts9.Storage.V1.StorageClasses.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts9.Storage.V1.StorageClasses.Request.Delete(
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
