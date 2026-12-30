public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
public import Kubernetes_Contracts_4
public import Kubernetes_Types_1

extension Kubernetes.Path.Apps.V1.Namespace.Deployment {
    public struct Status: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
        package let name: String
    }
}

extension Kubernetes.Path.Apps.V1.Namespace.Deployment {
    public var status: Kubernetes.Path.Apps.V1.Namespace.Deployment.Status { .init(contract: contract, namespace: namespace, name: name) }
}

extension Kubernetes.Path.Apps.V1.Namespace.Deployment.Status {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.AppsV1Deployment {
        try await self.contract.apps.v1.namespaces.deployments.status.get(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts4.Apps.V1.Namespaces.Deployments.Status.Request.GetQuery(pretty: pretty)
        )
    }

    public func replace(
        spec: Kubernetes.AppsV1DeploymentSpec,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        status: Kubernetes.AppsV1DeploymentStatus? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.AppsV1Deployment {
        try await self.contract.apps.v1.namespaces.deployments.status.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts4.Apps.V1.Namespaces.Deployments.Status.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts4.Apps.V1.Namespaces.Deployments.Status.Request.Replace(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata, status: status)
        ).body
    }

    public func patch(
        _ query: KubernetesContracts4.Apps.V1.Namespaces.Deployments.Status.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> Kubernetes.AppsV1Deployment {
        try await self.contract.apps.v1.namespaces.deployments.status.patch(namespace: self.namespace, name: self.name, query, request).body
    }

    public func replaceReply(
        spec: Kubernetes.AppsV1DeploymentSpec,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        status: Kubernetes.AppsV1DeploymentStatus? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.AppsV1Deployment> {
        try await self.contract.apps.v1.namespaces.deployments.status.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts4.Apps.V1.Namespaces.Deployments.Status.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts4.Apps.V1.Namespaces.Deployments.Status.Request.Replace(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata, status: status)
        )
    }

    public func patchReply(
        _ query: KubernetesContracts4.Apps.V1.Namespaces.Deployments.Status.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.AppsV1Deployment> {
        try await self.contract.apps.v1.namespaces.deployments.status.patch(namespace: self.namespace, name: self.name, query, request)
    }
}
