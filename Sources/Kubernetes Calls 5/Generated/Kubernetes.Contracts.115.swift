public import Async_Sequence
public import HTTP
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
import Kubernetes_Contracts_9
public import Kubernetes_Types_1

extension Kubernetes.Path.Storage.V1.Namespace {
    public struct CsiStorageCapacities: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
    }
}

extension Kubernetes.Path.Storage.V1.Namespace {
    public var csiStorageCapacities: Kubernetes.Path.Storage.V1.Namespace.CsiStorageCapacities { .init(contract: contract, namespace: namespace) }
}

extension Kubernetes.Path.Storage.V1.Namespace.CsiStorageCapacities {
    public func list(
        pretty: String? = nil,
        allowWatchBookmarks: Bool? = nil,
        continue: String? = nil,
        fieldSelector: String? = nil,
        labelSelector: String? = nil,
        limit: Int64? = nil,
        resourceVersion: String? = nil,
        resourceVersionMatch: String? = nil,
        sendInitialEvents: Bool? = nil,
        shardSelector: String? = nil,
        timeoutSeconds: Int64? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.StorageV1CSIStorageCapacityList {
        try await self.contract.storage.v1.namespaces.csiStorageCapacities.list(
            namespace: self.namespace,
            KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Request.ListQuery(
                pretty: pretty,
                allowWatchBookmarks: allowWatchBookmarks,
                continue: `continue`,
                fieldSelector: fieldSelector,
                labelSelector: labelSelector,
                limit: limit,
                resourceVersion: resourceVersion,
                resourceVersionMatch: resourceVersionMatch,
                sendInitialEvents: sendInitialEvents,
                shardSelector: shardSelector,
                timeoutSeconds: timeoutSeconds
            )
        )
    }

    public func watch(
        pretty: String? = nil,
        allowWatchBookmarks: Bool? = nil,
        continue: String? = nil,
        fieldSelector: String? = nil,
        labelSelector: String? = nil,
        limit: Int64? = nil,
        resourceVersion: String? = nil,
        resourceVersionMatch: String? = nil,
        sendInitialEvents: Bool? = nil,
        shardSelector: String? = nil,
        timeoutSeconds: Int64? = nil
    ) async throws(Kubernetes.Failure) -> Async.Sequence.Witness<Kubernetes.MetaV1WatchEvent, Kubernetes.Failure> {
        try await self.contract.storage.v1.namespaces.csiStorageCapacities.watch(
            namespace: self.namespace,
            KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Request.ListQuery(
                pretty: pretty,
                allowWatchBookmarks: allowWatchBookmarks,
                continue: `continue`,
                fieldSelector: fieldSelector,
                labelSelector: labelSelector,
                limit: limit,
                resourceVersion: resourceVersion,
                resourceVersionMatch: resourceVersionMatch,
                sendInitialEvents: sendInitialEvents,
                shardSelector: shardSelector,
                timeoutSeconds: timeoutSeconds
            )
        )
    }

    public func create(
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
        try await self.contract.storage.v1.namespaces.csiStorageCapacities.create(
            namespace: self.namespace,
            KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Request.CreateQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Request.Create(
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

    public func deleteCollection(
        pretty: String? = nil,
        continue: String? = nil,
        fieldSelector: String? = nil,
        labelSelector: String? = nil,
        limit: Int64? = nil,
        resourceVersion: String? = nil,
        resourceVersionMatch: String? = nil,
        sendInitialEvents: Bool? = nil,
        shardSelector: String? = nil,
        timeoutSeconds: Int64? = nil,
        apiVersion: String? = nil,
        dryRun: [String]? = nil,
        gracePeriodSeconds: Int64? = nil,
        ignoreStoreReadErrorWithClusterBreakingPotential: Bool? = nil,
        kind: String? = nil,
        orphanDependents: Bool? = nil,
        preconditions: Kubernetes.MetaV1Preconditions? = nil,
        propagationPolicy: String? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.StorageV1CSIStorageCapacityList {
        try await self.contract.storage.v1.namespaces.csiStorageCapacities.deleteCollection(
            namespace: self.namespace,
            KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Request.DeleteCollectionQuery(
                pretty: pretty,
                continue: `continue`,
                fieldSelector: fieldSelector,
                labelSelector: labelSelector,
                limit: limit,
                resourceVersion: resourceVersion,
                resourceVersionMatch: resourceVersionMatch,
                sendInitialEvents: sendInitialEvents,
                shardSelector: shardSelector,
                timeoutSeconds: timeoutSeconds
            ),
            KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Request.DeleteCollection(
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

    public func createReply(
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
        try await self.contract.storage.v1.namespaces.csiStorageCapacities.create(
            namespace: self.namespace,
            KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Request.CreateQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Request.Create(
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
}
