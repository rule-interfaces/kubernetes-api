public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
public import Kubernetes_Contracts_7
public import Kubernetes_Types_1

extension Kubernetes.Path.Node.V1 {
    public struct RuntimeClass: Sendable {
        package let contract: KubernetesContracts.API
        package let name: String
    }
}

extension Kubernetes.Path.Node.V1 {
    public func runtimeClass(_ name: String) -> Kubernetes.Path.Node.V1.RuntimeClass { .init(contract: contract, name: name) }
}

extension Kubernetes.Path.Node.V1.RuntimeClass {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.NodeV1RuntimeClass {
        try await self.contract.node.v1.runtimeClasses.get(name: self.name, KubernetesContracts7.Node.V1.RuntimeClasses.Request.GetQuery(pretty: pretty))
    }

    public func replace(
        handler: String,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        overhead: Kubernetes.NodeV1Overhead? = nil,
        scheduling: Kubernetes.NodeV1Scheduling? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.NodeV1RuntimeClass {
        try await self.contract.node.v1.runtimeClasses.replace(
            name: self.name,
            KubernetesContracts7.Node.V1.RuntimeClasses.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts7.Node.V1.RuntimeClasses.Request.Replace(handler: handler, apiVersion: apiVersion, kind: kind, metadata: metadata, overhead: overhead, scheduling: scheduling)
        ).body
    }

    public func patch(_ query: KubernetesContracts7.Node.V1.RuntimeClasses.Request.PatchQuery, _ request: HTTP.Body.Media) async throws(Kubernetes.Failure) -> Kubernetes.NodeV1RuntimeClass {
        try await self.contract.node.v1.runtimeClasses.patch(name: self.name, query, request).body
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.NodeV1RuntimeClassDeletion {
        try await self.contract.node.v1.runtimeClasses.delete(
            name: self.name,
            KubernetesContracts7.Node.V1.RuntimeClasses.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts7.Node.V1.RuntimeClasses.Request.Delete(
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
        handler: String,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        overhead: Kubernetes.NodeV1Overhead? = nil,
        scheduling: Kubernetes.NodeV1Scheduling? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.NodeV1RuntimeClass> {
        try await self.contract.node.v1.runtimeClasses.replace(
            name: self.name,
            KubernetesContracts7.Node.V1.RuntimeClasses.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts7.Node.V1.RuntimeClasses.Request.Replace(handler: handler, apiVersion: apiVersion, kind: kind, metadata: metadata, overhead: overhead, scheduling: scheduling)
        )
    }

    public func patchReply(
        _ query: KubernetesContracts7.Node.V1.RuntimeClasses.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.NodeV1RuntimeClass> {
        try await self.contract.node.v1.runtimeClasses.patch(name: self.name, query, request)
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
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.NodeV1RuntimeClassDeletion> {
        try await self.contract.node.v1.runtimeClasses.delete(
            name: self.name,
            KubernetesContracts7.Node.V1.RuntimeClasses.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts7.Node.V1.RuntimeClasses.Request.Delete(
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
