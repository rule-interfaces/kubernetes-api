public import Coder
public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import Kubernetes_Calls_1
public import Kubernetes_Contracts_6
public import Kubernetes_Types_1

extension Kubernetes.Path.Events.V1.Namespace {
    public struct Event: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
        package let name: String
    }
}

extension Kubernetes.Path.Events.V1.Namespace {
    public func event(_ name: String) -> Kubernetes.Path.Events.V1.Namespace.Event { .init(contract: contract, namespace: namespace, name: name) }
}

extension Kubernetes.Path.Events.V1.Namespace.Event {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.EventsV1Event {
        try await self.contract.events.v1.namespaces.events.get(namespace: self.namespace, name: self.name, KubernetesContracts6.Events.V1.Namespaces.Events.Request.GetQuery(pretty: pretty))
    }

    public func replace(
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        action: String? = nil,
        apiVersion: String? = nil,
        deprecatedCount: Int32? = nil,
        deprecatedFirstTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        deprecatedLastTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        deprecatedSource: Kubernetes.CoreV1EventSource? = nil,
        eventTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        note: String? = nil,
        reason: String? = nil,
        regarding: Kubernetes.CoreV1ObjectReference? = nil,
        related: Kubernetes.CoreV1ObjectReference? = nil,
        reportingController: String? = nil,
        reportingInstance: String? = nil,
        series: Kubernetes.EventsV1EventSeries? = nil,
        type: String? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.EventsV1Event {
        try await self.contract.events.v1.namespaces.events.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts6.Events.V1.Namespaces.Events.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts6.Events.V1.Namespaces.Events.Request.Replace(
                action: action,
                apiVersion: apiVersion,
                deprecatedCount: deprecatedCount,
                deprecatedFirstTimestamp: deprecatedFirstTimestamp,
                deprecatedLastTimestamp: deprecatedLastTimestamp,
                deprecatedSource: deprecatedSource,
                eventTime: eventTime,
                kind: kind,
                metadata: metadata,
                note: note,
                reason: reason,
                regarding: regarding,
                related: related,
                reportingController: reportingController,
                reportingInstance: reportingInstance,
                series: series,
                type: type
            )
        ).body
    }

    public func patch(_ query: KubernetesContracts6.Events.V1.Namespaces.Events.Request.PatchQuery, _ request: HTTP.Body.Media) async throws(Kubernetes.Failure) -> Kubernetes.EventsV1Event {
        try await self.contract.events.v1.namespaces.events.patch(namespace: self.namespace, name: self.name, query, request).body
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.EventsV1EventDeletion {
        try await self.contract.events.v1.namespaces.events.delete(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts6.Events.V1.Namespaces.Events.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts6.Events.V1.Namespaces.Events.Request.Delete(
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
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        action: String? = nil,
        apiVersion: String? = nil,
        deprecatedCount: Int32? = nil,
        deprecatedFirstTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        deprecatedLastTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        deprecatedSource: Kubernetes.CoreV1EventSource? = nil,
        eventTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        note: String? = nil,
        reason: String? = nil,
        regarding: Kubernetes.CoreV1ObjectReference? = nil,
        related: Kubernetes.CoreV1ObjectReference? = nil,
        reportingController: String? = nil,
        reportingInstance: String? = nil,
        series: Kubernetes.EventsV1EventSeries? = nil,
        type: String? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.EventsV1Event> {
        try await self.contract.events.v1.namespaces.events.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts6.Events.V1.Namespaces.Events.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts6.Events.V1.Namespaces.Events.Request.Replace(
                action: action,
                apiVersion: apiVersion,
                deprecatedCount: deprecatedCount,
                deprecatedFirstTimestamp: deprecatedFirstTimestamp,
                deprecatedLastTimestamp: deprecatedLastTimestamp,
                deprecatedSource: deprecatedSource,
                eventTime: eventTime,
                kind: kind,
                metadata: metadata,
                note: note,
                reason: reason,
                regarding: regarding,
                related: related,
                reportingController: reportingController,
                reportingInstance: reportingInstance,
                series: series,
                type: type
            )
        )
    }

    public func patchReply(
        _ query: KubernetesContracts6.Events.V1.Namespaces.Events.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.EventsV1Event> {
        try await self.contract.events.v1.namespaces.events.patch(namespace: self.namespace, name: self.name, query, request)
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
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.EventsV1EventDeletion> {
        try await self.contract.events.v1.namespaces.events.delete(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts6.Events.V1.Namespaces.Events.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts6.Events.V1.Namespaces.Events.Request.Delete(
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
