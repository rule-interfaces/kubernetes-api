public import HTTP
public import HTTP_Router_Stream
public import Kubernetes_Calls_1
import Kubernetes_Contracts_6
public import Kubernetes_Types_1

extension Kubernetes.Path.Discovery.V1 {
    public struct EndpointSlices: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Discovery.V1 {
    public var endpointSlices: Kubernetes.Path.Discovery.V1.EndpointSlices { .init(contract: contract) }
}

extension Kubernetes.Path.Discovery.V1.EndpointSlices {
    public func list(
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
        timeoutSeconds: Int64? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.DiscoveryV1EndpointSliceList {
        try await self.contract.discovery.v1.endpointSlices.list(
            KubernetesContracts6.Discovery.V1.EndpointSlices.Request.ListQuery(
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
                timeoutSeconds: timeoutSeconds
            )
        )
    }

    public func watch(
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
        timeoutSeconds: Int64? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Stream<Kubernetes.MetaV1WatchEvent, Kubernetes.Failure> {
        try await self.contract.discovery.v1.endpointSlices.watch(
            KubernetesContracts6.Discovery.V1.EndpointSlices.Request.ListQuery(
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
                timeoutSeconds: timeoutSeconds
            )
        )
    }
}
