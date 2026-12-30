public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
public import Kubernetes_Contracts_9
public import Kubernetes_Types_1

extension Kubernetes.Path.Storage.V1.Namespace {
    public struct CsiStorageCapacity: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
        package let name: String
    }
}

extension Kubernetes.Path.Storage.V1.Namespace {
    public func csiStorageCapacity(_ name: String) -> Kubernetes.Path.Storage.V1.Namespace.CsiStorageCapacity { .init(contract: contract, namespace: namespace, name: name) }
}

extension Kubernetes.Path.Storage.V1.Namespace.CsiStorageCapacity {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.StorageV1CSIStorageCapacity {
        try await self.contract.storage.v1.namespaces.csiStorageCapacities.get(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Request.GetQuery(pretty: pretty)
        )
    }

    public func replace(
        storageClassName: String,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        capacity: String? = nil,
        kind: String? = nil,
        maximumVolumeSize: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        nodeTopology: Kubernetes.MetaV1LabelSelector? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.StorageV1CSIStorageCapacity {
        try await self.contract.storage.v1.namespaces.csiStorageCapacities.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Request.Replace(
                storageClassName: storageClassName,
                apiVersion: apiVersion,
                capacity: capacity,
                kind: kind,
                maximumVolumeSize: maximumVolumeSize,
                metadata: metadata,
                nodeTopology: nodeTopology
            )
        ).body
    }

    public func patch(
        _ query: KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> Kubernetes.StorageV1CSIStorageCapacity {
        try await self.contract.storage.v1.namespaces.csiStorageCapacities.patch(namespace: self.namespace, name: self.name, query, request).body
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.StorageV1CSIStorageCapacityDeletion {
        try await self.contract.storage.v1.namespaces.csiStorageCapacities.delete(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Request.Delete(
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
        storageClassName: String,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        capacity: String? = nil,
        kind: String? = nil,
        maximumVolumeSize: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        nodeTopology: Kubernetes.MetaV1LabelSelector? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.StorageV1CSIStorageCapacity> {
        try await self.contract.storage.v1.namespaces.csiStorageCapacities.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Request.Replace(
                storageClassName: storageClassName,
                apiVersion: apiVersion,
                capacity: capacity,
                kind: kind,
                maximumVolumeSize: maximumVolumeSize,
                metadata: metadata,
                nodeTopology: nodeTopology
            )
        )
    }

    public func patchReply(
        _ query: KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.StorageV1CSIStorageCapacity> {
        try await self.contract.storage.v1.namespaces.csiStorageCapacities.patch(namespace: self.namespace, name: self.name, query, request)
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
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.StorageV1CSIStorageCapacityDeletion> {
        try await self.contract.storage.v1.namespaces.csiStorageCapacities.delete(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Request.Delete(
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
