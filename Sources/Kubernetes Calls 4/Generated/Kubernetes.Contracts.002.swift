public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
public import Kubernetes_Calls_3
public import Kubernetes_Contracts_7
public import Kubernetes_Types_1

extension Kubernetes.Path.Lifecycle.V1alpha1.Namespace.EvictionRequest {
    public struct Status: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
        package let name: String
    }
}

extension Kubernetes.Path.Lifecycle.V1alpha1.Namespace.EvictionRequest {
    public var status: Kubernetes.Path.Lifecycle.V1alpha1.Namespace.EvictionRequest.Status { .init(contract: contract, namespace: namespace, name: name) }
}

extension Kubernetes.Path.Lifecycle.V1alpha1.Namespace.EvictionRequest.Status {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.LifecycleV1alpha1EvictionRequest {
        try await self.contract.lifecycle.v1alpha1.namespaces.evictionRequests.status.get(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.EvictionRequests.Status.Request.GetQuery(pretty: pretty)
        )
    }

    public func replace(
        spec: Kubernetes.LifecycleV1alpha1EvictionRequestSpec,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        status: Kubernetes.LifecycleV1alpha1EvictionRequestStatus? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.LifecycleV1alpha1EvictionRequest {
        try await self.contract.lifecycle.v1alpha1.namespaces.evictionRequests.status.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.EvictionRequests.Status.Request.ReplaceQuery(
                pretty: pretty,
                dryRun: dryRun,
                fieldManager: fieldManager,
                fieldValidation: fieldValidation
            ),
            KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.EvictionRequests.Status.Request.Replace(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata, status: status)
        ).body
    }

    public func patch(
        _ query: KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.EvictionRequests.Status.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> Kubernetes.LifecycleV1alpha1EvictionRequest {
        try await self.contract.lifecycle.v1alpha1.namespaces.evictionRequests.status.patch(namespace: self.namespace, name: self.name, query, request).body
    }

    public func replaceReply(
        spec: Kubernetes.LifecycleV1alpha1EvictionRequestSpec,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        status: Kubernetes.LifecycleV1alpha1EvictionRequestStatus? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.LifecycleV1alpha1EvictionRequest> {
        try await self.contract.lifecycle.v1alpha1.namespaces.evictionRequests.status.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.EvictionRequests.Status.Request.ReplaceQuery(
                pretty: pretty,
                dryRun: dryRun,
                fieldManager: fieldManager,
                fieldValidation: fieldValidation
            ),
            KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.EvictionRequests.Status.Request.Replace(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata, status: status)
        )
    }

    public func patchReply(
        _ query: KubernetesContracts7.Lifecycle.V1alpha1.Namespaces.EvictionRequests.Status.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.LifecycleV1alpha1EvictionRequest> {
        try await self.contract.lifecycle.v1alpha1.namespaces.evictionRequests.status.patch(namespace: self.namespace, name: self.name, query, request)
    }
}
