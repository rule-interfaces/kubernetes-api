public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
public import Kubernetes_Contracts_7
public import Kubernetes_Types_1

extension Kubernetes.Path.Networking.V1 {
    public struct ServiceCidr: Sendable {
        package let contract: KubernetesContracts.API
        package let name: String
    }
}

extension Kubernetes.Path.Networking.V1 {
    public func serviceCidr(_ name: String) -> Kubernetes.Path.Networking.V1.ServiceCidr { .init(contract: contract, name: name) }
}

extension Kubernetes.Path.Networking.V1.ServiceCidr {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.NetworkingV1ServiceCIDR {
        try await self.contract.networking.v1.serviceCidrs.get(name: self.name, KubernetesContracts7.Networking.V1.ServiceCidrs.Request.GetQuery(pretty: pretty))
    }

    public func replace(
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        spec: Kubernetes.NetworkingV1ServiceCIDRSpec? = nil,
        status: Kubernetes.NetworkingV1ServiceCIDRStatus? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.NetworkingV1ServiceCIDR {
        try await self.contract.networking.v1.serviceCidrs.replace(
            name: self.name,
            KubernetesContracts7.Networking.V1.ServiceCidrs.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts7.Networking.V1.ServiceCidrs.Request.Replace(apiVersion: apiVersion, kind: kind, metadata: metadata, spec: spec, status: status)
        ).body
    }

    public func patch(_ query: KubernetesContracts7.Networking.V1.ServiceCidrs.Request.PatchQuery, _ request: HTTP.Body.Media) async throws(Kubernetes.Failure) -> Kubernetes.NetworkingV1ServiceCIDR {
        try await self.contract.networking.v1.serviceCidrs.patch(name: self.name, query, request).body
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.NetworkingV1ServiceCIDRDeletion {
        try await self.contract.networking.v1.serviceCidrs.delete(
            name: self.name,
            KubernetesContracts7.Networking.V1.ServiceCidrs.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts7.Networking.V1.ServiceCidrs.Request.Delete(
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
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        spec: Kubernetes.NetworkingV1ServiceCIDRSpec? = nil,
        status: Kubernetes.NetworkingV1ServiceCIDRStatus? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.NetworkingV1ServiceCIDR> {
        try await self.contract.networking.v1.serviceCidrs.replace(
            name: self.name,
            KubernetesContracts7.Networking.V1.ServiceCidrs.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts7.Networking.V1.ServiceCidrs.Request.Replace(apiVersion: apiVersion, kind: kind, metadata: metadata, spec: spec, status: status)
        )
    }

    public func patchReply(
        _ query: KubernetesContracts7.Networking.V1.ServiceCidrs.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.NetworkingV1ServiceCIDR> {
        try await self.contract.networking.v1.serviceCidrs.patch(name: self.name, query, request)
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
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.NetworkingV1ServiceCIDRDeletion> {
        try await self.contract.networking.v1.serviceCidrs.delete(
            name: self.name,
            KubernetesContracts7.Networking.V1.ServiceCidrs.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts7.Networking.V1.ServiceCidrs.Request.Delete(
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
