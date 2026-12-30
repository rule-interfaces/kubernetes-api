public import HTTP
public import HTTP_Router_Stream
public import Kubernetes_Calls_1
import Kubernetes_Contracts_7
public import Kubernetes_Types_1

extension Kubernetes.Path.Lifecycle.V1alpha1.Watch.Namespace {
    public struct Eviction: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
        package let name: String
    }
}

extension Kubernetes.Path.Lifecycle.V1alpha1.Watch.Namespace {
    public func eviction(_ name: String) -> Kubernetes.Path.Lifecycle.V1alpha1.Watch.Namespace.Eviction { .init(contract: contract, namespace: namespace, name: name) }
}

extension Kubernetes.Path.Lifecycle.V1alpha1.Watch.Namespace.Eviction {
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
        try await self.contract.lifecycle.v1alpha1.watch.namespaces.evictions.get(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts7.Lifecycle.V1alpha1.Watch.Namespaces.Evictions.Request.GetNamespaceNameQuery(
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
