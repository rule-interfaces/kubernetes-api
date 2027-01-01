public import Async_Sequence
public import HTTP
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
import Kubernetes_Contracts_8
public import Kubernetes_Types_1

extension Kubernetes.Path.Scheduling.V1alpha3.Namespace {
    public struct CompositePodGroups: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
    }
}

extension Kubernetes.Path.Scheduling.V1alpha3.Namespace {
    public var compositePodGroups: Kubernetes.Path.Scheduling.V1alpha3.Namespace.CompositePodGroups { .init(contract: contract, namespace: namespace) }
}

extension Kubernetes.Path.Scheduling.V1alpha3.Namespace.CompositePodGroups {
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.SchedulingV1alpha3CompositePodGroupList {
        try await self.contract.scheduling.v1alpha3.namespaces.compositePodGroups.list(
            namespace: self.namespace,
            KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Request.ListQuery(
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
        try await self.contract.scheduling.v1alpha3.namespaces.compositePodGroups.watch(
            namespace: self.namespace,
            KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Request.ListQuery(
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
        spec: Kubernetes.SchedulingV1alpha3CompositePodGroupSpec,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        status: Kubernetes.SchedulingV1alpha3CompositePodGroupStatus? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.SchedulingV1alpha3CompositePodGroup {
        try await self.contract.scheduling.v1alpha3.namespaces.compositePodGroups.create(
            namespace: self.namespace,
            KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Request.CreateQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Request.Create(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata, status: status)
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.SchedulingV1alpha3CompositePodGroupList {
        try await self.contract.scheduling.v1alpha3.namespaces.compositePodGroups.deleteCollection(
            namespace: self.namespace,
            KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Request.DeleteCollectionQuery(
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
            KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Request.DeleteCollection(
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
        spec: Kubernetes.SchedulingV1alpha3CompositePodGroupSpec,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        status: Kubernetes.SchedulingV1alpha3CompositePodGroupStatus? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.SchedulingV1alpha3CompositePodGroup> {
        try await self.contract.scheduling.v1alpha3.namespaces.compositePodGroups.create(
            namespace: self.namespace,
            KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Request.CreateQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts8.Scheduling.V1alpha3.Namespaces.CompositePodGroups.Request.Create(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata, status: status)
        )
    }
}
