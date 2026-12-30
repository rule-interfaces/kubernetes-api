public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
public import Kubernetes_Contracts_8
public import Kubernetes_Types_1

extension Kubernetes.Path.RbacAuthorization.V1 {
    public struct ClusterRole: Sendable {
        package let contract: KubernetesContracts.API
        package let name: String
    }
}

extension Kubernetes.Path.RbacAuthorization.V1 {
    public func clusterRole(_ name: String) -> Kubernetes.Path.RbacAuthorization.V1.ClusterRole { .init(contract: contract, name: name) }
}

extension Kubernetes.Path.RbacAuthorization.V1.ClusterRole {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.RbacV1ClusterRole {
        try await self.contract.rbacAuthorization.v1.clusterRoles.get(name: self.name, KubernetesContracts8.RbacAuthorization.V1.ClusterRoles.Request.GetQuery(pretty: pretty))
    }

    public func replace(
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        aggregationRule: Kubernetes.RbacV1AggregationRule? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        rules: [Kubernetes.RbacV1PolicyRule]? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.RbacV1ClusterRole {
        try await self.contract.rbacAuthorization.v1.clusterRoles.replace(
            name: self.name,
            KubernetesContracts8.RbacAuthorization.V1.ClusterRoles.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts8.RbacAuthorization.V1.ClusterRoles.Request.Replace(aggregationRule: aggregationRule, apiVersion: apiVersion, kind: kind, metadata: metadata, rules: rules)
        ).body
    }

    public func patch(_ query: KubernetesContracts8.RbacAuthorization.V1.ClusterRoles.Request.PatchQuery, _ request: HTTP.Body.Media) async throws(Kubernetes.Failure) -> Kubernetes.RbacV1ClusterRole {
        try await self.contract.rbacAuthorization.v1.clusterRoles.patch(name: self.name, query, request).body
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.RbacV1ClusterRoleDeletion {
        try await self.contract.rbacAuthorization.v1.clusterRoles.delete(
            name: self.name,
            KubernetesContracts8.RbacAuthorization.V1.ClusterRoles.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts8.RbacAuthorization.V1.ClusterRoles.Request.Delete(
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
        aggregationRule: Kubernetes.RbacV1AggregationRule? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        rules: [Kubernetes.RbacV1PolicyRule]? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.RbacV1ClusterRole> {
        try await self.contract.rbacAuthorization.v1.clusterRoles.replace(
            name: self.name,
            KubernetesContracts8.RbacAuthorization.V1.ClusterRoles.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts8.RbacAuthorization.V1.ClusterRoles.Request.Replace(aggregationRule: aggregationRule, apiVersion: apiVersion, kind: kind, metadata: metadata, rules: rules)
        )
    }

    public func patchReply(
        _ query: KubernetesContracts8.RbacAuthorization.V1.ClusterRoles.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.RbacV1ClusterRole> {
        try await self.contract.rbacAuthorization.v1.clusterRoles.patch(name: self.name, query, request)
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
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.RbacV1ClusterRoleDeletion> {
        try await self.contract.rbacAuthorization.v1.clusterRoles.delete(
            name: self.name,
            KubernetesContracts8.RbacAuthorization.V1.ClusterRoles.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts8.RbacAuthorization.V1.ClusterRoles.Request.Delete(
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
