public import HTTP
public import HTTP_Router_Stream
public import Kubernetes_Calls_1
import Kubernetes_Contracts_3
public import Kubernetes_Types_1

extension Kubernetes.Path.Admissionregistration.V1.Watch {
    public struct ValidatingWebhookConfigurations: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Admissionregistration.V1.Watch {
    public var validatingWebhookConfigurations: Kubernetes.Path.Admissionregistration.V1.Watch.ValidatingWebhookConfigurations { .init(contract: contract) }
}

extension Kubernetes.Path.Admissionregistration.V1.Watch.ValidatingWebhookConfigurations {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        allowWatchBookmarks: Bool? = nil,
        continue: String? = nil,
        fieldSelector: String? = nil,
        labelSelector: String? = nil,
        limit: Int64? = nil,
        pretty: String? = nil,
        resourceVersion: String? = nil,
        resourceVersionMatch: String? = nil,
        sendInitialEvents: Bool? = nil,
        shardSelector: String? = nil,
        timeoutSeconds: Int64? = nil,
        watch: Bool? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Stream<Kubernetes.MetaV1WatchEvent, Kubernetes.Failure> {
        try await self.contract.admissionregistration.v1.watch.validatingWebhookConfigurations.get(
            KubernetesContracts3.Admissionregistration.V1.Watch.ValidatingWebhookConfigurations.Request.GetQuery(
                allowWatchBookmarks: allowWatchBookmarks,
                continue: `continue`,
                fieldSelector: fieldSelector,
                labelSelector: labelSelector,
                limit: limit,
                pretty: pretty,
                resourceVersion: resourceVersion,
                resourceVersionMatch: resourceVersionMatch,
                sendInitialEvents: sendInitialEvents,
                shardSelector: shardSelector,
                timeoutSeconds: timeoutSeconds,
                watch: watch
            )
        )
    }
}
