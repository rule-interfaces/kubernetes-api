public import Async_Sequence
public import HTTP
public import HTTP_Router_Reply
public import JSON
public import Kubernetes_Calls_1
import Kubernetes_Contracts_6
public import Kubernetes_Types_1

extension Kubernetes.Path.InternalApiserver.V1alpha1 {
    public struct StorageVersions: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.InternalApiserver.V1alpha1 {
    public var storageVersions: Kubernetes.Path.InternalApiserver.V1alpha1.StorageVersions { .init(contract: contract) }
}

extension Kubernetes.Path.InternalApiserver.V1alpha1.StorageVersions {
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.ApiserverinternalV1alpha1StorageVersionList {
        try await self.contract.internalApiserver.v1alpha1.storageVersions.list(
            KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Request.ListQuery(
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
        try await self.contract.internalApiserver.v1alpha1.storageVersions.watch(
            KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Request.ListQuery(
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
        try await self.contract.internalApiserver.v1alpha1.storageVersions.create(
            KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Request.CreateQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Request.Create(metadata: metadata, apiVersion: apiVersion, kind: kind, spec: spec, status: status)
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.ApiserverinternalV1alpha1StorageVersionList {
        try await self.contract.internalApiserver.v1alpha1.storageVersions.deleteCollection(
            KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Request.DeleteCollectionQuery(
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
            KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Request.DeleteCollection(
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
        try await self.contract.internalApiserver.v1alpha1.storageVersions.create(
            KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Request.CreateQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts6.InternalApiserver.V1alpha1.StorageVersions.Request.Create(metadata: metadata, apiVersion: apiVersion, kind: kind, spec: spec, status: status)
        )
    }
}
