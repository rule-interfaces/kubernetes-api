public import Async_Sequence
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
import Kubernetes_Contracts_1
import Kubernetes_Contracts_10
public import Kubernetes_Types
public import Kubernetes_Types_1

extension Kubernetes.Path.Core.V1.Namespace {
    public struct Events: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
    }
}

extension Kubernetes.Path.Core.V1.Namespace {
    public var events: Kubernetes.Path.Core.V1.Namespace.Events { .init(contract: contract, namespace: namespace) }
}

extension Kubernetes.Path.Core.V1.Namespace.Events {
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.CoreV1EventList {
        try await self.contract.core.v1.namespaces.events.list(
            namespace: self.namespace,
            KubernetesContracts1.Core.V1.Namespaces.Events.Request.ListQuery(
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
        try await self.contract.core.v1.namespaces.events.watch(
            namespace: self.namespace,
            KubernetesContracts1.Core.V1.Namespaces.Events.Request.ListQuery(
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
        involvedObject: Kubernetes.CoreV1ObjectReference,
        metadata: Kubernetes.MetaV1ObjectMeta,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        action: String? = nil,
        apiVersion: String? = nil,
        count: Int32? = nil,
        eventTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        firstTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        kind: String? = nil,
        lastTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        message: String? = nil,
        reason: String? = nil,
        related: Kubernetes.CoreV1ObjectReference? = nil,
        reportingComponent: String? = nil,
        reportingInstance: String? = nil,
        series: Kubernetes.CoreV1EventSeries? = nil,
        source: Kubernetes.CoreV1EventSource? = nil,
        type: String? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.CoreV1Event {
        try await self.contract.core.v1.namespaces.events.create(
            namespace: self.namespace,
            KubernetesContracts1.Core.V1.Namespaces.Events.Request.CreateQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts1.Core.V1.Namespaces.Events.Request.Create(
                involvedObject: involvedObject,
                metadata: metadata,
                action: action,
                apiVersion: apiVersion,
                count: count,
                eventTime: eventTime,
                firstTimestamp: firstTimestamp,
                kind: kind,
                lastTimestamp: lastTimestamp,
                message: message,
                reason: reason,
                related: related,
                reportingComponent: reportingComponent,
                reportingInstance: reportingInstance,
                series: series,
                source: source,
                type: type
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.CoreV1EventList {
        try await self.contract.core.v1.namespaces.events.deleteCollection(
            namespace: self.namespace,
            KubernetesContracts1.Core.V1.Namespaces.Events.Request.DeleteCollectionQuery(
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
            KubernetesContracts1.Core.V1.Namespaces.Events.Request.DeleteCollection(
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
        involvedObject: Kubernetes.CoreV1ObjectReference,
        metadata: Kubernetes.MetaV1ObjectMeta,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        action: String? = nil,
        apiVersion: String? = nil,
        count: Int32? = nil,
        eventTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        firstTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        kind: String? = nil,
        lastTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        message: String? = nil,
        reason: String? = nil,
        related: Kubernetes.CoreV1ObjectReference? = nil,
        reportingComponent: String? = nil,
        reportingInstance: String? = nil,
        series: Kubernetes.CoreV1EventSeries? = nil,
        source: Kubernetes.CoreV1EventSource? = nil,
        type: String? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CoreV1Event> {
        try await self.contract.core.v1.namespaces.events.create(
            namespace: self.namespace,
            KubernetesContracts1.Core.V1.Namespaces.Events.Request.CreateQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts1.Core.V1.Namespaces.Events.Request.Create(
                involvedObject: involvedObject,
                metadata: metadata,
                action: action,
                apiVersion: apiVersion,
                count: count,
                eventTime: eventTime,
                firstTimestamp: firstTimestamp,
                kind: kind,
                lastTimestamp: lastTimestamp,
                message: message,
                reason: reason,
                related: related,
                reportingComponent: reportingComponent,
                reportingInstance: reportingInstance,
                series: series,
                source: source,
                type: type
            )
        )
    }
}
