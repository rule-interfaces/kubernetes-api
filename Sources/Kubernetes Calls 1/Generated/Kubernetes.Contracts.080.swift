public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
import Kubernetes_Contracts_10
public import Kubernetes_Contracts_2
public import Kubernetes_Types_1

extension Kubernetes.Path.Core.V1.Namespace {
    public struct Status: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
    }
}

extension Kubernetes.Path.Core.V1.Namespace {
    public var status: Kubernetes.Path.Core.V1.Namespace.Status { .init(contract: contract, namespace: namespace) }
}

extension Kubernetes.Path.Core.V1.Namespace.Status {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.CoreV1Namespace {
        try await self.contract.core.v1.namespaces.status.get(namespace: self.namespace, KubernetesContracts2.Core.V1.Namespaces.Status.Request.GetQuery(pretty: pretty))
    }

    public func replace(
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        spec: Kubernetes.CoreV1NamespaceSpec? = nil,
        status: Kubernetes.CoreV1NamespaceStatus? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.CoreV1Namespace {
        try await self.contract.core.v1.namespaces.status.replace(
            namespace: self.namespace,
            KubernetesContracts2.Core.V1.Namespaces.Status.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts2.Core.V1.Namespaces.Status.Request.Replace(apiVersion: apiVersion, kind: kind, metadata: metadata, spec: spec, status: status)
        ).body
    }

    public func patch(_ query: KubernetesContracts2.Core.V1.Namespaces.Status.Request.PatchQuery, _ request: HTTP.Body.Media) async throws(Kubernetes.Failure) -> Kubernetes.CoreV1Namespace {
        try await self.contract.core.v1.namespaces.status.patch(namespace: self.namespace, query, request).body
    }

    public func replaceReply(
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        spec: Kubernetes.CoreV1NamespaceSpec? = nil,
        status: Kubernetes.CoreV1NamespaceStatus? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CoreV1Namespace> {
        try await self.contract.core.v1.namespaces.status.replace(
            namespace: self.namespace,
            KubernetesContracts2.Core.V1.Namespaces.Status.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts2.Core.V1.Namespaces.Status.Request.Replace(apiVersion: apiVersion, kind: kind, metadata: metadata, spec: spec, status: status)
        )
    }

    public func patchReply(
        _ query: KubernetesContracts2.Core.V1.Namespaces.Status.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CoreV1Namespace> {
        try await self.contract.core.v1.namespaces.status.patch(namespace: self.namespace, query, request)
    }
}
