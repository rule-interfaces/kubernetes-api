public import Async_Sequence
public import HTTP
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
import Kubernetes_Contracts_10
import Kubernetes_Contracts_2
public import Kubernetes_Types_1

extension Kubernetes.Path.Resource.V1alpha3 {
    public struct ResourcePoolStatusRequests: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Resource.V1alpha3 {
    public var resourcePoolStatusRequests: Kubernetes.Path.Resource.V1alpha3.ResourcePoolStatusRequests { .init(contract: contract) }
}

extension Kubernetes.Path.Resource.V1alpha3.ResourcePoolStatusRequests {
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.ResourceV1alpha3ResourcePoolStatusRequestList {
        try await self.contract.resource.v1alpha3.resourcePoolStatusRequests.list(
            KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Request.ListQuery(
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
        try await self.contract.resource.v1alpha3.resourcePoolStatusRequests.watch(
            KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Request.ListQuery(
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
        spec: Kubernetes.ResourceV1alpha3ResourcePoolStatusRequestSpec,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        status: Kubernetes.ResourceV1alpha3ResourcePoolStatusRequestStatus? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.ResourceV1alpha3ResourcePoolStatusRequest {
        try await self.contract.resource.v1alpha3.resourcePoolStatusRequests.create(
            KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Request.CreateQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Request.Create(metadata: metadata, spec: spec, apiVersion: apiVersion, kind: kind, status: status)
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.ResourceV1alpha3ResourcePoolStatusRequestList {
        try await self.contract.resource.v1alpha3.resourcePoolStatusRequests.deleteCollection(
            KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Request.DeleteCollectionQuery(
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
            KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Request.DeleteCollection(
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
        spec: Kubernetes.ResourceV1alpha3ResourcePoolStatusRequestSpec,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        status: Kubernetes.ResourceV1alpha3ResourcePoolStatusRequestStatus? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.ResourceV1alpha3ResourcePoolStatusRequest> {
        try await self.contract.resource.v1alpha3.resourcePoolStatusRequests.create(
            KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Request.CreateQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Request.Create(metadata: metadata, spec: spec, apiVersion: apiVersion, kind: kind, status: status)
        )
    }
}
