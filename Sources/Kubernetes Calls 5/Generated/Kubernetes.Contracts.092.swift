public import Async_Sequence
public import HTTP
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
import Kubernetes_Contracts_9
public import Kubernetes_Types_1

extension Kubernetes.Path.Storage.V1 {
    public struct StorageClasses: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Storage.V1 {
    public var storageClasses: Kubernetes.Path.Storage.V1.StorageClasses { .init(contract: contract) }
}

extension Kubernetes.Path.Storage.V1.StorageClasses {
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.StorageV1StorageClassList {
        try await self.contract.storage.v1.storageClasses.list(
            KubernetesContracts9.Storage.V1.StorageClasses.Request.ListQuery(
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
        try await self.contract.storage.v1.storageClasses.watch(
            KubernetesContracts9.Storage.V1.StorageClasses.Request.ListQuery(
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
        try await self.contract.storage.v1.storageClasses.create(
            KubernetesContracts9.Storage.V1.StorageClasses.Request.CreateQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts9.Storage.V1.StorageClasses.Request.Create(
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.StorageV1StorageClassList {
        try await self.contract.storage.v1.storageClasses.deleteCollection(
            KubernetesContracts9.Storage.V1.StorageClasses.Request.DeleteCollectionQuery(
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
            KubernetesContracts9.Storage.V1.StorageClasses.Request.DeleteCollection(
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
        try await self.contract.storage.v1.storageClasses.create(
            KubernetesContracts9.Storage.V1.StorageClasses.Request.CreateQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts9.Storage.V1.StorageClasses.Request.Create(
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
}
