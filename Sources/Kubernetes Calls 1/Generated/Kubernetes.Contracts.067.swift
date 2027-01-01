public import Async_Sequence
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_4648
import Kubernetes_Contracts_1
import Kubernetes_Contracts_10
public import Kubernetes_Types
public import Kubernetes_Types_1

extension Kubernetes.Path.Core.V1.Namespace {
    public struct ConfigMaps: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
    }
}

extension Kubernetes.Path.Core.V1.Namespace {
    public var configMaps: Kubernetes.Path.Core.V1.Namespace.ConfigMaps { .init(contract: contract, namespace: namespace) }
}

extension Kubernetes.Path.Core.V1.Namespace.ConfigMaps {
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.CoreV1ConfigMapList {
        try await self.contract.core.v1.namespaces.configMaps.list(
            namespace: self.namespace,
            KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Request.ListQuery(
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
        try await self.contract.core.v1.namespaces.configMaps.watch(
            namespace: self.namespace,
            KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Request.ListQuery(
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
        binaryData: [String: IETF.RFC.`4648`.Base64.Bytes]? = nil,
        data: [String: String]? = nil,
        immutable: Bool? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.CoreV1ConfigMap {
        try await self.contract.core.v1.namespaces.configMaps.create(
            namespace: self.namespace,
            KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Request.CreateQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Request.Create(apiVersion: apiVersion, binaryData: binaryData, data: data, immutable: immutable, kind: kind, metadata: metadata)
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.CoreV1ConfigMapList {
        try await self.contract.core.v1.namespaces.configMaps.deleteCollection(
            namespace: self.namespace,
            KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Request.DeleteCollectionQuery(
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
            KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Request.DeleteCollection(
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
        binaryData: [String: IETF.RFC.`4648`.Base64.Bytes]? = nil,
        data: [String: String]? = nil,
        immutable: Bool? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CoreV1ConfigMap> {
        try await self.contract.core.v1.namespaces.configMaps.create(
            namespace: self.namespace,
            KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Request.CreateQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Request.Create(apiVersion: apiVersion, binaryData: binaryData, data: data, immutable: immutable, kind: kind, metadata: metadata)
        )
    }
}
