public import HTTP
public import HTTP_Router_Stream
public import Kubernetes_Calls_1
import Kubernetes_Contracts_9
public import Kubernetes_Types_1

extension Kubernetes.Path.Storage.V1.Watch {
    public struct VolumeAttributesClasses: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Storage.V1.Watch {
    public var volumeAttributesClasses: Kubernetes.Path.Storage.V1.Watch.VolumeAttributesClasses { .init(contract: contract) }
}

extension Kubernetes.Path.Storage.V1.Watch.VolumeAttributesClasses {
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
        try await self.contract.storage.v1.watch.volumeAttributesClasses.get(
            KubernetesContracts9.Storage.V1.Watch.VolumeAttributesClasses.Request.GetQuery(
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
