public import HTTP
public import HTTP_Router_Stream
public import Kubernetes_Calls_1
public import Kubernetes_Calls_4
import Kubernetes_Contracts_10
import Kubernetes_Contracts_3
public import Kubernetes_Types_1

extension Kubernetes.Path.Resource.V1beta2.Watch.Namespace {
    public struct ResourceClaimTemplate: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
        package let name: String
    }
}

extension Kubernetes.Path.Resource.V1beta2.Watch.Namespace {
    public func resourceClaimTemplate(_ name: String) -> Kubernetes.Path.Resource.V1beta2.Watch.Namespace.ResourceClaimTemplate { .init(contract: contract, namespace: namespace, name: name) }
}

extension Kubernetes.Path.Resource.V1beta2.Watch.Namespace.ResourceClaimTemplate {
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
        try await self.contract.resource.v1beta2.watch.namespaces.resourceClaimTemplates.get(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts3.Resource.V1beta2.Watch.Namespaces.ResourceClaimTemplates.Request.GetNamespaceNameQuery(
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
