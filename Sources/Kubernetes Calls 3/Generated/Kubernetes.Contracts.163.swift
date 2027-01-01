public import Async_Sequence
public import HTTP
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
import Kubernetes_Contracts_7
public import Kubernetes_Types_1

extension Kubernetes.Path.Lifecycle.V1alpha1.Namespace {
    public struct Evictions: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
    }
}

extension Kubernetes.Path.Lifecycle.V1alpha1.Namespace {
    public var evictions: Kubernetes.Path.Lifecycle.V1alpha1.Namespace.Evictions { .init(contract: contract, namespace: namespace) }
}

extension Kubernetes.Path.Lifecycle.V1alpha1.Namespace.Evictions {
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.LifecycleV1alpha1EvictionList {
        try await self.contract.lifecycle.v1alpha1.namespaces.evictions.list(
            namespace: self.namespace,
            KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Request.ListQuery(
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
        try await self.contract.lifecycle.v1alpha1.namespaces.evictions.watch(
            namespace: self.namespace,
            KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Request.ListQuery(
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
        spec: Kubernetes.LifecycleV1alpha1EvictionSpec,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        status: Kubernetes.LifecycleV1alpha1EvictionStatus? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.LifecycleV1alpha1Eviction {
        try await self.contract.lifecycle.v1alpha1.namespaces.evictions.create(
            namespace: self.namespace,
            KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Request.CreateQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Request.Create(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata, status: status)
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.LifecycleV1alpha1EvictionList {
        try await self.contract.lifecycle.v1alpha1.namespaces.evictions.deleteCollection(
            namespace: self.namespace,
            KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Request.DeleteCollectionQuery(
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
            KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Request.DeleteCollection(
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
        spec: Kubernetes.LifecycleV1alpha1EvictionSpec,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        status: Kubernetes.LifecycleV1alpha1EvictionStatus? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.LifecycleV1alpha1Eviction> {
        try await self.contract.lifecycle.v1alpha1.namespaces.evictions.create(
            namespace: self.namespace,
            KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Request.CreateQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.Evictions.Request.Create(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata, status: status)
        )
    }
}
