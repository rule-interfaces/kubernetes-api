public import HTTP
public import HTTP_Router_Stream
public import Kubernetes_Calls_1
import Kubernetes_Contracts_6
public import Kubernetes_Types_1

extension Kubernetes.Path.Coordination.V1alpha2.Watch.Namespace {
    public struct LeaseCandidate: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
        package let name: String
    }
}

extension Kubernetes.Path.Coordination.V1alpha2.Watch.Namespace {
    public func leaseCandidate(_ name: String) -> Kubernetes.Path.Coordination.V1alpha2.Watch.Namespace.LeaseCandidate { .init(contract: contract, namespace: namespace, name: name) }
}

extension Kubernetes.Path.Coordination.V1alpha2.Watch.Namespace.LeaseCandidate {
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
        try await self.contract.coordination.v1alpha2.watch.namespaces.leaseCandidates.get(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts6.Coordination.V1alpha2.Watch.Namespaces.LeaseCandidates.Request.GetNamespaceNameQuery(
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
