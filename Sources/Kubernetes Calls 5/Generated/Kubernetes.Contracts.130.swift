public import Async_Sequence
public import HTTP
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
import Kubernetes_Contracts_9
public import Kubernetes_Types_1

extension Kubernetes.Path.Storagemigration.V1beta1 {
    public struct StorageVersionMigrations: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Storagemigration.V1beta1 {
    public var storageVersionMigrations: Kubernetes.Path.Storagemigration.V1beta1.StorageVersionMigrations { .init(contract: contract) }
}

extension Kubernetes.Path.Storagemigration.V1beta1.StorageVersionMigrations {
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.StoragemigrationV1beta1StorageVersionMigrationList {
        try await self.contract.storagemigration.v1beta1.storageVersionMigrations.list(
            KubernetesContracts9.Storagemigration.V1beta1.StorageVersionMigrations.Request.ListQuery(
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
        try await self.contract.storagemigration.v1beta1.storageVersionMigrations.watch(
            KubernetesContracts9.Storagemigration.V1beta1.StorageVersionMigrations.Request.ListQuery(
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
        try await self.contract.storagemigration.v1beta1.storageVersionMigrations.create(
            KubernetesContracts9.Storagemigration.V1beta1.StorageVersionMigrations.Request.CreateQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts9.Storagemigration.V1beta1.StorageVersionMigrations.Request.Create(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata, status: status)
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.StoragemigrationV1beta1StorageVersionMigrationList {
        try await self.contract.storagemigration.v1beta1.storageVersionMigrations.deleteCollection(
            KubernetesContracts9.Storagemigration.V1beta1.StorageVersionMigrations.Request.DeleteCollectionQuery(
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
            KubernetesContracts9.Storagemigration.V1beta1.StorageVersionMigrations.Request.DeleteCollection(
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
        try await self.contract.storagemigration.v1beta1.storageVersionMigrations.create(
            KubernetesContracts9.Storagemigration.V1beta1.StorageVersionMigrations.Request.CreateQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts9.Storagemigration.V1beta1.StorageVersionMigrations.Request.Create(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata, status: status)
        )
    }
}
