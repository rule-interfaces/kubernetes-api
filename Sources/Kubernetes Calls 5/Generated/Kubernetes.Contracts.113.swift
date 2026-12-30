public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
public import Kubernetes_Contracts_9
public import Kubernetes_Types_1

extension Kubernetes.Path.Storage.V1.CsiNode {
    public struct Status: Sendable {
        package let contract: KubernetesContracts.API
        package let name: String
    }
}

extension Kubernetes.Path.Storage.V1.CsiNode {
    public var status: Kubernetes.Path.Storage.V1.CsiNode.Status { .init(contract: contract, name: name) }
}

extension Kubernetes.Path.Storage.V1.CsiNode.Status {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.StorageV1CSINode {
        try await self.contract.storage.v1.csiNodes.status.get(name: self.name, KubernetesContracts9.Storage.V1.CsiNodes.Status.Request.GetQuery(pretty: pretty))
    }

    public func replace(
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        spec: Kubernetes.StorageV1CSINodeSpec? = nil,
        status: Kubernetes.StorageV1CSINodeStatus? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.StorageV1CSINode {
        try await self.contract.storage.v1.csiNodes.status.replace(
            name: self.name,
            KubernetesContracts9.Storage.V1.CsiNodes.Status.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts9.Storage.V1.CsiNodes.Status.Request.Replace(apiVersion: apiVersion, kind: kind, metadata: metadata, spec: spec, status: status)
        ).body
    }

    public func patch(_ query: KubernetesContracts9.Storage.V1.CsiNodes.Status.Request.PatchQuery, _ request: HTTP.Body.Media) async throws(Kubernetes.Failure) -> Kubernetes.StorageV1CSINode {
        try await self.contract.storage.v1.csiNodes.status.patch(name: self.name, query, request).body
    }

    public func replaceReply(
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        spec: Kubernetes.StorageV1CSINodeSpec? = nil,
        status: Kubernetes.StorageV1CSINodeStatus? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.StorageV1CSINode> {
        try await self.contract.storage.v1.csiNodes.status.replace(
            name: self.name,
            KubernetesContracts9.Storage.V1.CsiNodes.Status.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts9.Storage.V1.CsiNodes.Status.Request.Replace(apiVersion: apiVersion, kind: kind, metadata: metadata, spec: spec, status: status)
        )
    }

    public func patchReply(
        _ query: KubernetesContracts9.Storage.V1.CsiNodes.Status.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.StorageV1CSINode> {
        try await self.contract.storage.v1.csiNodes.status.patch(name: self.name, query, request)
    }
}
