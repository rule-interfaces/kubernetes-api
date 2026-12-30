public import HTTP
public import HTTP_Router_Stream
public import Kubernetes_Calls_1
import Kubernetes_Contracts_6
public import Kubernetes_Types_1

extension Kubernetes.Path.Coordination.V1.Watch.Namespace {
    public struct Leases: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
    }
}

extension Kubernetes.Path.Coordination.V1.Watch.Namespace {
    public var leases: Kubernetes.Path.Coordination.V1.Watch.Namespace.Leases { .init(contract: contract, namespace: namespace) }
}

extension Kubernetes.Path.Coordination.V1.Watch.Namespace.Leases {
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
        try await self.contract.coordination.v1.watch.namespaces.leases.get(
            namespace: self.namespace,
            KubernetesContracts6.Coordination.V1.Watch.Namespaces.Leases.Request.GetNamespaceQuery(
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
