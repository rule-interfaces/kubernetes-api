public import HTTP
public import HTTP_Router_Stream
import Kubernetes_Contracts_10
public import Kubernetes_Types
public import Kubernetes_Types_1

extension Kubernetes.Path.Core.V1 {
    public struct PersistentVolumeClaims: Sendable {
        package let contract: KubernetesContracts.API
    }
}

extension Kubernetes.Path.Core.V1 {
    public var persistentVolumeClaims: Kubernetes.Path.Core.V1.PersistentVolumeClaims { .init(contract: contract) }
}

extension Kubernetes.Path.Core.V1.PersistentVolumeClaims {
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.CoreV1PersistentVolumeClaimList {
        try await self.contract.core.v1.persistentVolumeClaims.list(
            KubernetesContracts10.Core.V1.PersistentVolumeClaims.Request.ListQuery(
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
        try await self.contract.core.v1.persistentVolumeClaims.watch(
            KubernetesContracts10.Core.V1.PersistentVolumeClaims.Request.ListQuery(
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
