public import HTTP
public import HTTP_Router_Stream
public import Kubernetes_Calls_1
public import Kubernetes_Calls_4
import Kubernetes_Contracts_10
import Kubernetes_Contracts_3
public import Kubernetes_Types_1

extension Kubernetes.Path.Resource.V1beta2.Watch {
    public struct ResourceClaimTemplates: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Resource.V1beta2.Watch {
    public var resourceClaimTemplates: Kubernetes.Path.Resource.V1beta2.Watch.ResourceClaimTemplates { .init(contract: contract) }
}

extension Kubernetes.Path.Resource.V1beta2.Watch.ResourceClaimTemplates {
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
        try await self.contract.resource.v1beta2.watch.resourceClaimTemplates.get(
            KubernetesContracts3.Resource.V1beta2.Watch.ResourceClaimTemplates.Request.GetQuery(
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
