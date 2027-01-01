public import Async_Sequence
public import HTTP
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
import Kubernetes_Contracts_4
public import Kubernetes_Types_1

extension Kubernetes.Path.Apps.V1.Namespace {
    public struct Deployments: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
    }
}

extension Kubernetes.Path.Apps.V1.Namespace {
    public var deployments: Kubernetes.Path.Apps.V1.Namespace.Deployments { .init(contract: contract, namespace: namespace) }
}

extension Kubernetes.Path.Apps.V1.Namespace.Deployments {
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.AppsV1DeploymentList {
        try await self.contract.apps.v1.namespaces.deployments.list(
            namespace: self.namespace,
            KubernetesContracts4.Apps.V1.Namespaces.Deployments.Request.ListQuery(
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
        try await self.contract.apps.v1.namespaces.deployments.watch(
            namespace: self.namespace,
            KubernetesContracts4.Apps.V1.Namespaces.Deployments.Request.ListQuery(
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
        spec: Kubernetes.AppsV1DeploymentSpec,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        status: Kubernetes.AppsV1DeploymentStatus? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.AppsV1Deployment {
        try await self.contract.apps.v1.namespaces.deployments.create(
            namespace: self.namespace,
            KubernetesContracts4.Apps.V1.Namespaces.Deployments.Request.CreateQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts4.Apps.V1.Namespaces.Deployments.Request.Create(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata, status: status)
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.AppsV1DeploymentList {
        try await self.contract.apps.v1.namespaces.deployments.deleteCollection(
            namespace: self.namespace,
            KubernetesContracts4.Apps.V1.Namespaces.Deployments.Request.DeleteCollectionQuery(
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
            KubernetesContracts4.Apps.V1.Namespaces.Deployments.Request.DeleteCollection(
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
        spec: Kubernetes.AppsV1DeploymentSpec,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        status: Kubernetes.AppsV1DeploymentStatus? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.AppsV1Deployment> {
        try await self.contract.apps.v1.namespaces.deployments.create(
            namespace: self.namespace,
            KubernetesContracts4.Apps.V1.Namespaces.Deployments.Request.CreateQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts4.Apps.V1.Namespaces.Deployments.Request.Create(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata, status: status)
        )
    }
}
