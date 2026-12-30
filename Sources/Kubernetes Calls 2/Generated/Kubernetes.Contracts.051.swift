public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
public import Kubernetes_Contracts_4
public import Kubernetes_Types_1

extension Kubernetes.Path.Apiextensions.V1.CustomResourceDefinition {
    public struct Status: Sendable {
        package let contract: KubernetesContracts.API
        package let name: String
    }
}

extension Kubernetes.Path.Apiextensions.V1.CustomResourceDefinition {
    public var status: Kubernetes.Path.Apiextensions.V1.CustomResourceDefinition.Status { .init(contract: contract, name: name) }
}

extension Kubernetes.Path.Apiextensions.V1.CustomResourceDefinition.Status {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.ApiextensionsV1CustomResourceDefinition {
        try await self.contract.apiextensions.v1.customResourceDefinitions.status.get(
            name: self.name,
            KubernetesContracts4.Apiextensions.V1.CustomResourceDefinitions.Status.Request.GetQuery(pretty: pretty)
        )
    }

    public func replace(
        spec: Kubernetes.ApiextensionsV1CustomResourceDefinitionSpec,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        status: Kubernetes.ApiextensionsV1CustomResourceDefinitionStatus? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.ApiextensionsV1CustomResourceDefinition {
        try await self.contract.apiextensions.v1.customResourceDefinitions.status.replace(
            name: self.name,
            KubernetesContracts4.Apiextensions.V1.CustomResourceDefinitions.Status.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts4.Apiextensions.V1.CustomResourceDefinitions.Status.Request.Replace(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata, status: status)
        ).body
    }

    public func patch(
        _ query: KubernetesContracts4.Apiextensions.V1.CustomResourceDefinitions.Status.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> Kubernetes.ApiextensionsV1CustomResourceDefinition {
        try await self.contract.apiextensions.v1.customResourceDefinitions.status.patch(name: self.name, query, request).body
    }

    public func replaceReply(
        spec: Kubernetes.ApiextensionsV1CustomResourceDefinitionSpec,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        status: Kubernetes.ApiextensionsV1CustomResourceDefinitionStatus? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.ApiextensionsV1CustomResourceDefinition> {
        try await self.contract.apiextensions.v1.customResourceDefinitions.status.replace(
            name: self.name,
            KubernetesContracts4.Apiextensions.V1.CustomResourceDefinitions.Status.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts4.Apiextensions.V1.CustomResourceDefinitions.Status.Request.Replace(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata, status: status)
        )
    }

    public func patchReply(
        _ query: KubernetesContracts4.Apiextensions.V1.CustomResourceDefinitions.Status.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.ApiextensionsV1CustomResourceDefinition> {
        try await self.contract.apiextensions.v1.customResourceDefinitions.status.patch(name: self.name, query, request)
    }
}
