public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
public import Kubernetes_Contracts_6
public import Kubernetes_Types_1

extension Kubernetes.Path.Discovery.V1.Namespace {
    public struct EndpointSlice: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
        package let name: String
    }
}

extension Kubernetes.Path.Discovery.V1.Namespace {
    public func endpointSlice(_ name: String) -> Kubernetes.Path.Discovery.V1.Namespace.EndpointSlice { .init(contract: contract, namespace: namespace, name: name) }
}

extension Kubernetes.Path.Discovery.V1.Namespace.EndpointSlice {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.DiscoveryV1EndpointSlice {
        try await self.contract.discovery.v1.namespaces.endpointSlices.get(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Request.GetQuery(pretty: pretty)
        )
    }

    public func replace(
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
        try await self.contract.discovery.v1.namespaces.endpointSlices.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Request.Replace(
                addressType: addressType,
                apiVersion: apiVersion,
                endpoints: endpoints,
                kind: kind,
                metadata: metadata,
                ports: ports
            )
        ).body
    }

    public func patch(
        _ query: KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> Kubernetes.DiscoveryV1EndpointSlice {
        try await self.contract.discovery.v1.namespaces.endpointSlices.patch(namespace: self.namespace, name: self.name, query, request).body
    }

    public func delete(
        pretty: String? = nil,
        apiVersion: String? = nil,
        dryRun: [String]? = nil,
        gracePeriodSeconds: Int64? = nil,
        ignoreStoreReadErrorWithClusterBreakingPotential: Bool? = nil,
        kind: String? = nil,
        orphanDependents: Bool? = nil,
        preconditions: Kubernetes.MetaV1Preconditions? = nil,
        propagationPolicy: String? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.DiscoveryV1EndpointSliceDeletion {
        try await self.contract.discovery.v1.namespaces.endpointSlices.delete(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Request.Delete(
                apiVersion: apiVersion,
                dryRun: dryRun,
                gracePeriodSeconds: gracePeriodSeconds,
                ignoreStoreReadErrorWithClusterBreakingPotential: ignoreStoreReadErrorWithClusterBreakingPotential,
                kind: kind,
                orphanDependents: orphanDependents,
                preconditions: preconditions,
                propagationPolicy: propagationPolicy
            )
        ).body
    }

    public func replaceReply(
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
        try await self.contract.discovery.v1.namespaces.endpointSlices.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Request.Replace(
                addressType: addressType,
                apiVersion: apiVersion,
                endpoints: endpoints,
                kind: kind,
                metadata: metadata,
                ports: ports
            )
        )
    }

    public func patchReply(
        _ query: KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.DiscoveryV1EndpointSlice> {
        try await self.contract.discovery.v1.namespaces.endpointSlices.patch(namespace: self.namespace, name: self.name, query, request)
    }

    public func deleteReply(
        pretty: String? = nil,
        apiVersion: String? = nil,
        dryRun: [String]? = nil,
        gracePeriodSeconds: Int64? = nil,
        ignoreStoreReadErrorWithClusterBreakingPotential: Bool? = nil,
        kind: String? = nil,
        orphanDependents: Bool? = nil,
        preconditions: Kubernetes.MetaV1Preconditions? = nil,
        propagationPolicy: String? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.DiscoveryV1EndpointSliceDeletion> {
        try await self.contract.discovery.v1.namespaces.endpointSlices.delete(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Request.Delete(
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
}
