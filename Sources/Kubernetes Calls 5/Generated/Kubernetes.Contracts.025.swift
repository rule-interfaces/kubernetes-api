public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
public import Kubernetes_Calls_4
import Kubernetes_Contracts_10
public import Kubernetes_Contracts_3
public import Kubernetes_Types_1

extension Kubernetes.Path.Resource.V1beta2.Namespace {
    public struct ResourceClaimTemplate: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
        package let name: String
    }
}

extension Kubernetes.Path.Resource.V1beta2.Namespace {
    public func resourceClaimTemplate(_ name: String) -> Kubernetes.Path.Resource.V1beta2.Namespace.ResourceClaimTemplate { .init(contract: contract, namespace: namespace, name: name) }
}

extension Kubernetes.Path.Resource.V1beta2.Namespace.ResourceClaimTemplate {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.ResourceV1beta2ResourceClaimTemplate {
        try await self.contract.resource.v1beta2.namespaces.resourceClaimTemplates.get(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Request.GetQuery(pretty: pretty)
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
        spec: Kubernetes.ResourceV1beta2ResourceClaimTemplateSpec? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.ResourceV1beta2ResourceClaimTemplate {
        try await self.contract.resource.v1beta2.namespaces.resourceClaimTemplates.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Request.Replace(apiVersion: apiVersion, kind: kind, metadata: metadata, spec: spec)
        ).body
    }

    public func patch(
        _ query: KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> Kubernetes.ResourceV1beta2ResourceClaimTemplate {
        try await self.contract.resource.v1beta2.namespaces.resourceClaimTemplates.patch(namespace: self.namespace, name: self.name, query, request).body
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.ResourceV1beta2ResourceClaimTemplate {
        try await self.contract.resource.v1beta2.namespaces.resourceClaimTemplates.delete(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Request.Delete(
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
        spec: Kubernetes.ResourceV1beta2ResourceClaimTemplateSpec? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.ResourceV1beta2ResourceClaimTemplate> {
        try await self.contract.resource.v1beta2.namespaces.resourceClaimTemplates.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Request.Replace(apiVersion: apiVersion, kind: kind, metadata: metadata, spec: spec)
        )
    }

    public func patchReply(
        _ query: KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.ResourceV1beta2ResourceClaimTemplate> {
        try await self.contract.resource.v1beta2.namespaces.resourceClaimTemplates.patch(namespace: self.namespace, name: self.name, query, request)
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
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.ResourceV1beta2ResourceClaimTemplate> {
        try await self.contract.resource.v1beta2.namespaces.resourceClaimTemplates.delete(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts3.Resource.V1beta2.Namespaces.ResourceClaimTemplates.Request.Delete(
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
