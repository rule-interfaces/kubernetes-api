public import Async_Sequence
public import HTTP
public import HTTP_Router_Reply
import Kubernetes_Contracts_3
public import Kubernetes_Types
public import Kubernetes_Types_1

extension Kubernetes.Path.Admissionregistration.V1 {
    public struct MutatingWebhookConfigurations: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Admissionregistration.V1 {
    public var mutatingWebhookConfigurations: Kubernetes.Path.Admissionregistration.V1.MutatingWebhookConfigurations { .init(contract: contract) }
}

extension Kubernetes.Path.Admissionregistration.V1.MutatingWebhookConfigurations {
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.AdmissionregistrationV1MutatingWebhookConfigurationList {
        try await self.contract.admissionregistration.v1.mutatingWebhookConfigurations.list(
            KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Request.ListQuery(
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
        try await self.contract.admissionregistration.v1.mutatingWebhookConfigurations.watch(
            KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Request.ListQuery(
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
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        webhooks: [Kubernetes.AdmissionregistrationV1MutatingWebhook]? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.AdmissionregistrationV1MutatingWebhookConfiguration {
        try await self.contract.admissionregistration.v1.mutatingWebhookConfigurations.create(
            KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Request.CreateQuery(
                pretty: pretty,
                dryRun: dryRun,
                fieldManager: fieldManager,
                fieldValidation: fieldValidation
            ),
            KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Request.Create(apiVersion: apiVersion, kind: kind, metadata: metadata, webhooks: webhooks)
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.AdmissionregistrationV1MutatingWebhookConfigurationList {
        try await self.contract.admissionregistration.v1.mutatingWebhookConfigurations.deleteCollection(
            KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Request.DeleteCollectionQuery(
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
            KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Request.DeleteCollection(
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
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        webhooks: [Kubernetes.AdmissionregistrationV1MutatingWebhook]? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.AdmissionregistrationV1MutatingWebhookConfiguration> {
        try await self.contract.admissionregistration.v1.mutatingWebhookConfigurations.create(
            KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Request.CreateQuery(
                pretty: pretty,
                dryRun: dryRun,
                fieldManager: fieldManager,
                fieldValidation: fieldValidation
            ),
            KubernetesContracts3.Admissionregistration.V1.MutatingWebhookConfigurations.Request.Create(apiVersion: apiVersion, kind: kind, metadata: metadata, webhooks: webhooks)
        )
    }
}
