public import Async_Sequence
public import HTTP
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
import Kubernetes_Contracts_8
public import Kubernetes_Types_1

extension Kubernetes.Path.Scheduling.V1 {
    public struct PriorityClasses: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Scheduling.V1 {
    public var priorityClasses: Kubernetes.Path.Scheduling.V1.PriorityClasses { .init(contract: contract) }
}

extension Kubernetes.Path.Scheduling.V1.PriorityClasses {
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.SchedulingV1PriorityClassList {
        try await self.contract.scheduling.v1.priorityClasses.list(
            KubernetesContracts8.Scheduling.V1.PriorityClasses.Request.ListQuery(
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
        try await self.contract.scheduling.v1.priorityClasses.watch(
            KubernetesContracts8.Scheduling.V1.PriorityClasses.Request.ListQuery(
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
        description: String? = nil,
        globalDefault: Bool? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        preemptionPolicy: String? = nil,
        value: Int32? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.SchedulingV1PriorityClass {
        try await self.contract.scheduling.v1.priorityClasses.create(
            KubernetesContracts8.Scheduling.V1.PriorityClasses.Request.CreateQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts8.Scheduling.V1.PriorityClasses.Request.Create(
                apiVersion: apiVersion,
                description: description,
                globalDefault: globalDefault,
                kind: kind,
                metadata: metadata,
                preemptionPolicy: preemptionPolicy,
                value: value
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.SchedulingV1PriorityClassList {
        try await self.contract.scheduling.v1.priorityClasses.deleteCollection(
            KubernetesContracts8.Scheduling.V1.PriorityClasses.Request.DeleteCollectionQuery(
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
            KubernetesContracts8.Scheduling.V1.PriorityClasses.Request.DeleteCollection(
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
        description: String? = nil,
        globalDefault: Bool? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        preemptionPolicy: String? = nil,
        value: Int32? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.SchedulingV1PriorityClass> {
        try await self.contract.scheduling.v1.priorityClasses.create(
            KubernetesContracts8.Scheduling.V1.PriorityClasses.Request.CreateQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts8.Scheduling.V1.PriorityClasses.Request.Create(
                apiVersion: apiVersion,
                description: description,
                globalDefault: globalDefault,
                kind: kind,
                metadata: metadata,
                preemptionPolicy: preemptionPolicy,
                value: value
            )
        )
    }
}
