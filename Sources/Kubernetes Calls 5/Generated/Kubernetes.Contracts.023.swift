public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
public import Kubernetes_Calls_4
import Kubernetes_Contracts_10
public import Kubernetes_Contracts_3
public import Kubernetes_Types_1

extension Kubernetes.Path.Resource.V1beta2.Namespace {
    public struct ResourceClaim: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
        package let name: String
    }
}

extension Kubernetes.Path.Resource.V1beta2.Namespace {
    public func resourceClaim(_ name: String) -> Kubernetes.Path.Resource.V1beta2.Namespace.ResourceClaim { .init(contract: contract, namespace: namespace, name: name) }
}

extension Kubernetes.Path.Resource.V1beta2.Namespace.ResourceClaim {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.ResourceV1beta2ResourceClaim {
        try await self.contract.resource.v1beta2.namespaces.resourceClaims.get(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaims.Request.GetQuery(pretty: pretty)
        )
    }

    public func replace(
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        spec: Kubernetes.ResourceV1beta2ResourceClaimSpec? = nil,
        status: Kubernetes.ResourceV1beta2ResourceClaimStatus? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.ResourceV1beta2ResourceClaim {
        try await self.contract.resource.v1beta2.namespaces.resourceClaims.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaims.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaims.Request.Replace(apiVersion: apiVersion, kind: kind, metadata: metadata, spec: spec, status: status)
        ).body
    }

    public func patch(
        _ query: KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaims.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> Kubernetes.ResourceV1beta2ResourceClaim {
        try await self.contract.resource.v1beta2.namespaces.resourceClaims.patch(namespace: self.namespace, name: self.name, query, request).body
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.ResourceV1beta2ResourceClaim {
        try await self.contract.resource.v1beta2.namespaces.resourceClaims.delete(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaims.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaims.Request.Delete(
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
        spec: Kubernetes.ResourceV1beta2ResourceClaimSpec? = nil,
        status: Kubernetes.ResourceV1beta2ResourceClaimStatus? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.ResourceV1beta2ResourceClaim> {
        try await self.contract.resource.v1beta2.namespaces.resourceClaims.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaims.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaims.Request.Replace(apiVersion: apiVersion, kind: kind, metadata: metadata, spec: spec, status: status)
        )
    }

    public func patchReply(
        _ query: KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaims.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.ResourceV1beta2ResourceClaim> {
        try await self.contract.resource.v1beta2.namespaces.resourceClaims.patch(namespace: self.namespace, name: self.name, query, request)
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
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.ResourceV1beta2ResourceClaim> {
        try await self.contract.resource.v1beta2.namespaces.resourceClaims.delete(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaims.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaims.Request.Delete(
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
