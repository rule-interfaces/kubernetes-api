public import Async_Sequence
public import HTTP
public import HTTP_Router_Reply
import Kubernetes_Contracts_1
import Kubernetes_Contracts_10
public import Kubernetes_Types
public import Kubernetes_Types_1

extension Kubernetes.Path.Core.V1.Namespace {
    public struct ServiceAccounts: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
    }
}

extension Kubernetes.Path.Core.V1.Namespace {
    public var serviceAccounts: Kubernetes.Path.Core.V1.Namespace.ServiceAccounts { .init(contract: contract, namespace: namespace) }
}

extension Kubernetes.Path.Core.V1.Namespace.ServiceAccounts {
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.CoreV1ServiceAccountList {
        try await self.contract.core.v1.namespaces.serviceAccounts.list(
            namespace: self.namespace,
            KubernetesContracts1.Core.V1.Namespaces.ServiceAccounts.Request.ListQuery(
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
        try await self.contract.core.v1.namespaces.serviceAccounts.watch(
            namespace: self.namespace,
            KubernetesContracts1.Core.V1.Namespaces.ServiceAccounts.Request.ListQuery(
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
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        automountServiceAccountToken: Bool? = nil,
        imagePullSecrets: [Kubernetes.CoreV1LocalObjectReference]? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        secrets: [Kubernetes.CoreV1ObjectReference]? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.CoreV1ServiceAccount {
        try await self.contract.core.v1.namespaces.serviceAccounts.create(
            namespace: self.namespace,
            KubernetesContracts1.Core.V1.Namespaces.ServiceAccounts.Request.CreateQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts1.Core.V1.Namespaces.ServiceAccounts.Request.Create(
                apiVersion: apiVersion,
                automountServiceAccountToken: automountServiceAccountToken,
                imagePullSecrets: imagePullSecrets,
                kind: kind,
                metadata: metadata,
                secrets: secrets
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.CoreV1ServiceAccountList {
        try await self.contract.core.v1.namespaces.serviceAccounts.deleteCollection(
            namespace: self.namespace,
            KubernetesContracts1.Core.V1.Namespaces.ServiceAccounts.Request.DeleteCollectionQuery(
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
            KubernetesContracts1.Core.V1.Namespaces.ServiceAccounts.Request.DeleteCollection(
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
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        automountServiceAccountToken: Bool? = nil,
        imagePullSecrets: [Kubernetes.CoreV1LocalObjectReference]? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        secrets: [Kubernetes.CoreV1ObjectReference]? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CoreV1ServiceAccount> {
        try await self.contract.core.v1.namespaces.serviceAccounts.create(
            namespace: self.namespace,
            KubernetesContracts1.Core.V1.Namespaces.ServiceAccounts.Request.CreateQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts1.Core.V1.Namespaces.ServiceAccounts.Request.Create(
                apiVersion: apiVersion,
                automountServiceAccountToken: automountServiceAccountToken,
                imagePullSecrets: imagePullSecrets,
                kind: kind,
                metadata: metadata,
                secrets: secrets
            )
        )
    }
}
