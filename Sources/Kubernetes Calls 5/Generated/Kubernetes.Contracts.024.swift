public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
public import Kubernetes_Calls_4
import Kubernetes_Contracts_10
public import Kubernetes_Contracts_3
public import Kubernetes_Types_1

extension Kubernetes.Path.Resource.V1beta2.Namespace.ResourceClaim {
    public struct Status: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
        package let name: String
    }
}

extension Kubernetes.Path.Resource.V1beta2.Namespace.ResourceClaim {
    public var status: Kubernetes.Path.Resource.V1beta2.Namespace.ResourceClaim.Status { .init(contract: contract, namespace: namespace, name: name) }
}

extension Kubernetes.Path.Resource.V1beta2.Namespace.ResourceClaim.Status {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.ResourceV1beta2ResourceClaim {
        try await self.contract.resource.v1beta2.namespaces.resourceClaims.status.get(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaims.Status.Request.GetQuery(pretty: pretty)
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
        try await self.contract.resource.v1beta2.namespaces.resourceClaims.status.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaims.Status.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaims.Status.Request.Replace(apiVersion: apiVersion, kind: kind, metadata: metadata, spec: spec, status: status)
        ).body
    }

    public func patch(
        _ query: KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaims.Status.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> Kubernetes.ResourceV1beta2ResourceClaim {
        try await self.contract.resource.v1beta2.namespaces.resourceClaims.status.patch(namespace: self.namespace, name: self.name, query, request).body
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
        try await self.contract.resource.v1beta2.namespaces.resourceClaims.status.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaims.Status.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaims.Status.Request.Replace(apiVersion: apiVersion, kind: kind, metadata: metadata, spec: spec, status: status)
        )
    }

    public func patchReply(
        _ query: KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaims.Status.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.ResourceV1beta2ResourceClaim> {
        try await self.contract.resource.v1beta2.namespaces.resourceClaims.status.patch(namespace: self.namespace, name: self.name, query, request)
    }
}
