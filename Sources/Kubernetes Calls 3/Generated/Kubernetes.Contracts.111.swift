public import Async_Sequence
public import HTTP
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
import Kubernetes_Contracts_6
public import Kubernetes_Types_1

extension Kubernetes.Path.Discovery.V1.Namespace {
    public struct EndpointSlices: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
    }
}

extension Kubernetes.Path.Discovery.V1.Namespace {
    public var endpointSlices: Kubernetes.Path.Discovery.V1.Namespace.EndpointSlices { .init(contract: contract, namespace: namespace) }
}

extension Kubernetes.Path.Discovery.V1.Namespace.EndpointSlices {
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.DiscoveryV1EndpointSliceList {
        try await self.contract.discovery.v1.namespaces.endpointSlices.list(
            namespace: self.namespace,
            KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Request.ListQuery(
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
        try await self.contract.discovery.v1.namespaces.endpointSlices.watch(
            namespace: self.namespace,
            KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Request.ListQuery(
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
        addressType: String,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        endpoints: [Kubernetes.DiscoveryV1Endpoint]? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        ports: [Kubernetes.DiscoveryV1EndpointPort]? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.DiscoveryV1EndpointSlice {
        try await self.contract.discovery.v1.namespaces.endpointSlices.create(
            namespace: self.namespace,
            KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Request.CreateQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Request.Create(
                addressType: addressType,
                apiVersion: apiVersion,
                endpoints: endpoints,
                kind: kind,
                metadata: metadata,
                ports: ports
            )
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.DiscoveryV1EndpointSliceList {
        try await self.contract.discovery.v1.namespaces.endpointSlices.deleteCollection(
            namespace: self.namespace,
            KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Request.DeleteCollectionQuery(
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
            KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Request.DeleteCollection(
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
        addressType: String,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        endpoints: [Kubernetes.DiscoveryV1Endpoint]? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        ports: [Kubernetes.DiscoveryV1EndpointPort]? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.DiscoveryV1EndpointSlice> {
        try await self.contract.discovery.v1.namespaces.endpointSlices.create(
            namespace: self.namespace,
            KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Request.CreateQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Request.Create(
                addressType: addressType,
                apiVersion: apiVersion,
                endpoints: endpoints,
                kind: kind,
                metadata: metadata,
                ports: ports
            )
        )
    }
}
