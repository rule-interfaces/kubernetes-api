public import Coder
public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import Kubernetes_Contracts_1
import Kubernetes_Contracts_10
public import Kubernetes_Types_1

extension Kubernetes.Path.Core.V1.Namespace {
    public struct Event: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
        package let name: String
    }
}

extension Kubernetes.Path.Core.V1.Namespace {
    public func event(_ name: String) -> Kubernetes.Path.Core.V1.Namespace.Event { .init(contract: contract, namespace: namespace, name: name) }
}

extension Kubernetes.Path.Core.V1.Namespace.Event {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.CoreV1Event {
        try await self.contract.core.v1.namespaces.events.get(namespace: self.namespace, name: self.name, KubernetesContracts1.Core.V1.Namespaces.Events.Request.GetQuery(pretty: pretty))
    }

    public func replace(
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
        try await self.contract.core.v1.namespaces.events.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts1.Core.V1.Namespaces.Events.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts1.Core.V1.Namespaces.Events.Request.Replace(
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

    public func patch(_ query: KubernetesContracts1.Core.V1.Namespaces.Events.Request.PatchQuery, _ request: HTTP.Body.Media) async throws(Kubernetes.Failure) -> Kubernetes.CoreV1Event {
        try await self.contract.core.v1.namespaces.events.patch(namespace: self.namespace, name: self.name, query, request).body
    }

    public func delete(
        pretty: String? = nil,
        apiVersion: String? = nil,
        dryRun: [String]? = nil,
        gracePeriodSeconds: Int64? = nil,
        ignoreStoreReadErrorWithClusterBreakingPotential: Bool? = nil,
        kind: String? = nil,
        orphanDependents: Bool? = nil,
        preconditions: Kubernetes.MetaV1Preconditions? = nil,
        propagationPolicy: String? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.CoreV1EventDeletion {
        try await self.contract.core.v1.namespaces.events.delete(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts1.Core.V1.Namespaces.Events.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts1.Core.V1.Namespaces.Events.Request.Delete(
                apiVersion: apiVersion,
                dryRun: dryRun,
                gracePeriodSeconds: gracePeriodSeconds,
                ignoreStoreReadErrorWithClusterBreakingPotential: ignoreStoreReadErrorWithClusterBreakingPotential,
                kind: kind,
                orphanDependents: orphanDependents,
                preconditions: preconditions,
                propagationPolicy: propagationPolicy
            )
        ).body
    }

    public func replaceReply(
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
        try await self.contract.core.v1.namespaces.events.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts1.Core.V1.Namespaces.Events.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts1.Core.V1.Namespaces.Events.Request.Replace(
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

    public func patchReply(
        _ query: KubernetesContracts1.Core.V1.Namespaces.Events.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CoreV1Event> {
        try await self.contract.core.v1.namespaces.events.patch(namespace: self.namespace, name: self.name, query, request)
    }

    public func deleteReply(
        pretty: String? = nil,
        apiVersion: String? = nil,
        dryRun: [String]? = nil,
        gracePeriodSeconds: Int64? = nil,
        ignoreStoreReadErrorWithClusterBreakingPotential: Bool? = nil,
        kind: String? = nil,
        orphanDependents: Bool? = nil,
        preconditions: Kubernetes.MetaV1Preconditions? = nil,
        propagationPolicy: String? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CoreV1EventDeletion> {
        try await self.contract.core.v1.namespaces.events.delete(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts1.Core.V1.Namespaces.Events.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts1.Core.V1.Namespaces.Events.Request.Delete(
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
}
