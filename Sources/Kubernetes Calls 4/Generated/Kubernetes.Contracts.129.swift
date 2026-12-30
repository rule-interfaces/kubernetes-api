public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
import Kubernetes_Contracts_10
public import Kubernetes_Contracts_2
public import Kubernetes_Types_1

extension Kubernetes.Path.Resource.V1alpha3 {
    public struct ResourcePoolStatusRequest: Sendable {
        package let contract: KubernetesContracts.API
        package let name: String
    }
}

extension Kubernetes.Path.Resource.V1alpha3 {
    public func resourcePoolStatusRequest(_ name: String) -> Kubernetes.Path.Resource.V1alpha3.ResourcePoolStatusRequest { .init(contract: contract, name: name) }
}

extension Kubernetes.Path.Resource.V1alpha3.ResourcePoolStatusRequest {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.ResourceV1alpha3ResourcePoolStatusRequest {
        try await self.contract.resource.v1alpha3.resourcePoolStatusRequests.get(name: self.name, KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Request.GetQuery(pretty: pretty))
    }

    public func replace(
        metadata: Kubernetes.MetaV1ObjectMeta,
        spec: Kubernetes.ResourceV1alpha3ResourcePoolStatusRequestSpec,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        status: Kubernetes.ResourceV1alpha3ResourcePoolStatusRequestStatus? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.ResourceV1alpha3ResourcePoolStatusRequest {
        try await self.contract.resource.v1alpha3.resourcePoolStatusRequests.replace(
            name: self.name,
            KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Request.Replace(metadata: metadata, spec: spec, apiVersion: apiVersion, kind: kind, status: status)
        ).body
    }

    public func patch(
        _ query: KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> Kubernetes.ResourceV1alpha3ResourcePoolStatusRequest {
        try await self.contract.resource.v1alpha3.resourcePoolStatusRequests.patch(name: self.name, query, request).body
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.ResourceV1alpha3ResourcePoolStatusRequest {
        try await self.contract.resource.v1alpha3.resourcePoolStatusRequests.delete(
            name: self.name,
            KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Request.Delete(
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
        metadata: Kubernetes.MetaV1ObjectMeta,
        spec: Kubernetes.ResourceV1alpha3ResourcePoolStatusRequestSpec,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        status: Kubernetes.ResourceV1alpha3ResourcePoolStatusRequestStatus? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.ResourceV1alpha3ResourcePoolStatusRequest> {
        try await self.contract.resource.v1alpha3.resourcePoolStatusRequests.replace(
            name: self.name,
            KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Request.Replace(metadata: metadata, spec: spec, apiVersion: apiVersion, kind: kind, status: status)
        )
    }

    public func patchReply(
        _ query: KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.ResourceV1alpha3ResourcePoolStatusRequest> {
        try await self.contract.resource.v1alpha3.resourcePoolStatusRequests.patch(name: self.name, query, request)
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
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.ResourceV1alpha3ResourcePoolStatusRequest> {
        try await self.contract.resource.v1alpha3.resourcePoolStatusRequests.delete(
            name: self.name,
            KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts2.Resource.V1alpha3.ResourcePoolStatusRequests.Request.Delete(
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
