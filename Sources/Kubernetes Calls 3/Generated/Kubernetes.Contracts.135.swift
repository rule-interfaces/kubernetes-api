public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
public import Kubernetes_Contracts_6
public import Kubernetes_Types_1

extension Kubernetes.Path.FlowcontrolApiserver.V1 {
    public struct FlowSchema: Sendable {
        package let contract: KubernetesContracts.API
        package let name: String
    }
}

extension Kubernetes.Path.FlowcontrolApiserver.V1 {
    public func flowSchema(_ name: String) -> Kubernetes.Path.FlowcontrolApiserver.V1.FlowSchema { .init(contract: contract, name: name) }
}

extension Kubernetes.Path.FlowcontrolApiserver.V1.FlowSchema {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.FlowcontrolV1FlowSchema {
        try await self.contract.flowcontrolApiserver.v1.flowSchemas.get(name: self.name, KubernetesContracts6.FlowcontrolApiserver.V1.FlowSchemas.Request.GetQuery(pretty: pretty))
    }

    public func replace(
        spec: Kubernetes.FlowcontrolV1FlowSchemaSpec,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        status: Kubernetes.FlowcontrolV1FlowSchemaStatus? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.FlowcontrolV1FlowSchema {
        try await self.contract.flowcontrolApiserver.v1.flowSchemas.replace(
            name: self.name,
            KubernetesContracts6.FlowcontrolApiserver.V1.FlowSchemas.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts6.FlowcontrolApiserver.V1.FlowSchemas.Request.Replace(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata, status: status)
        ).body
    }

    public func patch(
        _ query: KubernetesContracts6.FlowcontrolApiserver.V1.FlowSchemas.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> Kubernetes.FlowcontrolV1FlowSchema {
        try await self.contract.flowcontrolApiserver.v1.flowSchemas.patch(name: self.name, query, request).body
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.FlowcontrolV1FlowSchemaDeletion {
        try await self.contract.flowcontrolApiserver.v1.flowSchemas.delete(
            name: self.name,
            KubernetesContracts6.FlowcontrolApiserver.V1.FlowSchemas.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts6.FlowcontrolApiserver.V1.FlowSchemas.Request.Delete(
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
        spec: Kubernetes.FlowcontrolV1FlowSchemaSpec,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        status: Kubernetes.FlowcontrolV1FlowSchemaStatus? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.FlowcontrolV1FlowSchema> {
        try await self.contract.flowcontrolApiserver.v1.flowSchemas.replace(
            name: self.name,
            KubernetesContracts6.FlowcontrolApiserver.V1.FlowSchemas.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts6.FlowcontrolApiserver.V1.FlowSchemas.Request.Replace(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata, status: status)
        )
    }

    public func patchReply(
        _ query: KubernetesContracts6.FlowcontrolApiserver.V1.FlowSchemas.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.FlowcontrolV1FlowSchema> {
        try await self.contract.flowcontrolApiserver.v1.flowSchemas.patch(name: self.name, query, request)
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
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.FlowcontrolV1FlowSchemaDeletion> {
        try await self.contract.flowcontrolApiserver.v1.flowSchemas.delete(
            name: self.name,
            KubernetesContracts6.FlowcontrolApiserver.V1.FlowSchemas.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts6.FlowcontrolApiserver.V1.FlowSchemas.Request.Delete(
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
