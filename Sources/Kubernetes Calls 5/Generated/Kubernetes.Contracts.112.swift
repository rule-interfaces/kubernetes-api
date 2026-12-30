public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
public import Kubernetes_Contracts_9
public import Kubernetes_Types_1

extension Kubernetes.Path.Storage.V1 {
    public struct CsiNode: Sendable {
        package let contract: KubernetesContracts.API
        package let name: String
    }
}

extension Kubernetes.Path.Storage.V1 {
    public func csiNode(_ name: String) -> Kubernetes.Path.Storage.V1.CsiNode { .init(contract: contract, name: name) }
}

extension Kubernetes.Path.Storage.V1.CsiNode {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.StorageV1CSINode {
        try await self.contract.storage.v1.csiNodes.get(name: self.name, KubernetesContracts9.Storage.V1.CsiNodes.Request.GetQuery(pretty: pretty))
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
        try await self.contract.storage.v1.csiNodes.replace(
            name: self.name,
            KubernetesContracts9.Storage.V1.CsiNodes.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts9.Storage.V1.CsiNodes.Request.Replace(apiVersion: apiVersion, kind: kind, metadata: metadata, spec: spec, status: status)
        ).body
    }

    public func patch(_ query: KubernetesContracts9.Storage.V1.CsiNodes.Request.PatchQuery, _ request: HTTP.Body.Media) async throws(Kubernetes.Failure) -> Kubernetes.StorageV1CSINode {
        try await self.contract.storage.v1.csiNodes.patch(name: self.name, query, request).body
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.StorageV1CSINode {
        try await self.contract.storage.v1.csiNodes.delete(
            name: self.name,
            KubernetesContracts9.Storage.V1.CsiNodes.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts9.Storage.V1.CsiNodes.Request.Delete(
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
        spec: Kubernetes.StorageV1CSINodeSpec? = nil,
        status: Kubernetes.StorageV1CSINodeStatus? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.StorageV1CSINode> {
        try await self.contract.storage.v1.csiNodes.replace(
            name: self.name,
            KubernetesContracts9.Storage.V1.CsiNodes.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts9.Storage.V1.CsiNodes.Request.Replace(apiVersion: apiVersion, kind: kind, metadata: metadata, spec: spec, status: status)
        )
    }

    public func patchReply(
        _ query: KubernetesContracts9.Storage.V1.CsiNodes.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.StorageV1CSINode> {
        try await self.contract.storage.v1.csiNodes.patch(name: self.name, query, request)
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
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.StorageV1CSINode> {
        try await self.contract.storage.v1.csiNodes.delete(
            name: self.name,
            KubernetesContracts9.Storage.V1.CsiNodes.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts9.Storage.V1.CsiNodes.Request.Delete(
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
