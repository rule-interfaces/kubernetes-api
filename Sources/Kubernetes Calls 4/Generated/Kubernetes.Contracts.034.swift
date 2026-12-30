public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
public import Kubernetes_Contracts_7
public import Kubernetes_Types_1

extension Kubernetes.Path.Networking.V1.Namespace.Ingress {
    public struct Status: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
        package let name: String
    }
}

extension Kubernetes.Path.Networking.V1.Namespace.Ingress {
    public var status: Kubernetes.Path.Networking.V1.Namespace.Ingress.Status { .init(contract: contract, namespace: namespace, name: name) }
}

extension Kubernetes.Path.Networking.V1.Namespace.Ingress.Status {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.NetworkingV1Ingress {
        try await self.contract.networking.v1.namespaces.ingresses.status.get(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts7.Networking.V1.Namespaces.Ingresses.Status.Request.GetQuery(pretty: pretty)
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
        spec: Kubernetes.NetworkingV1IngressSpec? = nil,
        status: Kubernetes.NetworkingV1IngressStatus? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.NetworkingV1Ingress {
        try await self.contract.networking.v1.namespaces.ingresses.status.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts7.Networking.V1.Namespaces.Ingresses.Status.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts7.Networking.V1.Namespaces.Ingresses.Status.Request.Replace(apiVersion: apiVersion, kind: kind, metadata: metadata, spec: spec, status: status)
        ).body
    }

    public func patch(
        _ query: KubernetesContracts7.Networking.V1.Namespaces.Ingresses.Status.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> Kubernetes.NetworkingV1Ingress {
        try await self.contract.networking.v1.namespaces.ingresses.status.patch(namespace: self.namespace, name: self.name, query, request).body
    }

    public func replaceReply(
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        spec: Kubernetes.NetworkingV1IngressSpec? = nil,
        status: Kubernetes.NetworkingV1IngressStatus? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.NetworkingV1Ingress> {
        try await self.contract.networking.v1.namespaces.ingresses.status.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts7.Networking.V1.Namespaces.Ingresses.Status.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts7.Networking.V1.Namespaces.Ingresses.Status.Request.Replace(apiVersion: apiVersion, kind: kind, metadata: metadata, spec: spec, status: status)
        )
    }

    public func patchReply(
        _ query: KubernetesContracts7.Networking.V1.Namespaces.Ingresses.Status.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.NetworkingV1Ingress> {
        try await self.contract.networking.v1.namespaces.ingresses.status.patch(namespace: self.namespace, name: self.name, query, request)
    }
}
