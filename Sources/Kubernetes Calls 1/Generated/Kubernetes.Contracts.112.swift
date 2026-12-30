public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import Kubernetes_Contracts_10
public import Kubernetes_Types_1

extension Kubernetes.Path.Core.V1.Node {
    public struct Status: Sendable {
        package let contract: KubernetesContracts.API
        package let name: String
    }
}

extension Kubernetes.Path.Core.V1.Node {
    public var status: Kubernetes.Path.Core.V1.Node.Status { .init(contract: contract, name: name) }
}

extension Kubernetes.Path.Core.V1.Node.Status {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.CoreV1Node {
        try await self.contract.core.v1.nodes.status.get(name: self.name, KubernetesContracts10.Core.V1.Nodes.Status.Request.GetQuery(pretty: pretty))
    }

    public func replace(
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        spec: Kubernetes.CoreV1NodeSpec? = nil,
        status: Kubernetes.CoreV1NodeStatus? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.CoreV1Node {
        try await self.contract.core.v1.nodes.status.replace(
            name: self.name,
            KubernetesContracts10.Core.V1.Nodes.Status.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts10.Core.V1.Nodes.Status.Request.Replace(apiVersion: apiVersion, kind: kind, metadata: metadata, spec: spec, status: status)
        ).body
    }

    public func patch(_ query: KubernetesContracts10.Core.V1.Nodes.Status.Request.PatchQuery, _ request: HTTP.Body.Media) async throws(Kubernetes.Failure) -> Kubernetes.CoreV1Node {
        try await self.contract.core.v1.nodes.status.patch(name: self.name, query, request).body
    }

    public func replaceReply(
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        spec: Kubernetes.CoreV1NodeSpec? = nil,
        status: Kubernetes.CoreV1NodeStatus? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CoreV1Node> {
        try await self.contract.core.v1.nodes.status.replace(
            name: self.name,
            KubernetesContracts10.Core.V1.Nodes.Status.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts10.Core.V1.Nodes.Status.Request.Replace(apiVersion: apiVersion, kind: kind, metadata: metadata, spec: spec, status: status)
        )
    }

    public func patchReply(
        _ query: KubernetesContracts10.Core.V1.Nodes.Status.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CoreV1Node> {
        try await self.contract.core.v1.nodes.status.patch(name: self.name, query, request)
    }
}
