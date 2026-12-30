public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
public import Kubernetes_Contracts_8
public import Kubernetes_Types_1

extension Kubernetes.Path.RbacAuthorization.V1 {
    public struct ClusterRoleBinding: Sendable {
        package let contract: KubernetesContracts.API
        package let name: String
    }
}

extension Kubernetes.Path.RbacAuthorization.V1 {
    public func clusterRoleBinding(_ name: String) -> Kubernetes.Path.RbacAuthorization.V1.ClusterRoleBinding { .init(contract: contract, name: name) }
}

extension Kubernetes.Path.RbacAuthorization.V1.ClusterRoleBinding {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.RbacV1ClusterRoleBinding {
        try await self.contract.rbacAuthorization.v1.clusterRoleBindings.get(name: self.name, KubernetesContracts8.RbacAuthorization.V1.ClusterRoleBindings.Request.GetQuery(pretty: pretty))
    }

    public func replace(
        roleRef: Kubernetes.RbacV1RoleRef,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        subjects: [Kubernetes.RbacV1Subject]? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.RbacV1ClusterRoleBinding {
        try await self.contract.rbacAuthorization.v1.clusterRoleBindings.replace(
            name: self.name,
            KubernetesContracts8.RbacAuthorization.V1.ClusterRoleBindings.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts8.RbacAuthorization.V1.ClusterRoleBindings.Request.Replace(roleRef: roleRef, apiVersion: apiVersion, kind: kind, metadata: metadata, subjects: subjects)
        ).body
    }

    public func patch(
        _ query: KubernetesContracts8.RbacAuthorization.V1.ClusterRoleBindings.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> Kubernetes.RbacV1ClusterRoleBinding {
        try await self.contract.rbacAuthorization.v1.clusterRoleBindings.patch(name: self.name, query, request).body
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.RbacV1ClusterRoleBindingDeletion {
        try await self.contract.rbacAuthorization.v1.clusterRoleBindings.delete(
            name: self.name,
            KubernetesContracts8.RbacAuthorization.V1.ClusterRoleBindings.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts8.RbacAuthorization.V1.ClusterRoleBindings.Request.Delete(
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
        roleRef: Kubernetes.RbacV1RoleRef,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        subjects: [Kubernetes.RbacV1Subject]? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.RbacV1ClusterRoleBinding> {
        try await self.contract.rbacAuthorization.v1.clusterRoleBindings.replace(
            name: self.name,
            KubernetesContracts8.RbacAuthorization.V1.ClusterRoleBindings.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts8.RbacAuthorization.V1.ClusterRoleBindings.Request.Replace(roleRef: roleRef, apiVersion: apiVersion, kind: kind, metadata: metadata, subjects: subjects)
        )
    }

    public func patchReply(
        _ query: KubernetesContracts8.RbacAuthorization.V1.ClusterRoleBindings.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.RbacV1ClusterRoleBinding> {
        try await self.contract.rbacAuthorization.v1.clusterRoleBindings.patch(name: self.name, query, request)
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
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.RbacV1ClusterRoleBindingDeletion> {
        try await self.contract.rbacAuthorization.v1.clusterRoleBindings.delete(
            name: self.name,
            KubernetesContracts8.RbacAuthorization.V1.ClusterRoleBindings.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts8.RbacAuthorization.V1.ClusterRoleBindings.Request.Delete(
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
