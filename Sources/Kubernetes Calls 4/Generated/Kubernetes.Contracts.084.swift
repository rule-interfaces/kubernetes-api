public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
public import Kubernetes_Contracts_8
public import Kubernetes_Types_1

extension Kubernetes.Path.RbacAuthorization.V1.Namespace {
    public struct RoleBinding: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
        package let name: String
    }
}

extension Kubernetes.Path.RbacAuthorization.V1.Namespace {
    public func roleBinding(_ name: String) -> Kubernetes.Path.RbacAuthorization.V1.Namespace.RoleBinding { .init(contract: contract, namespace: namespace, name: name) }
}

extension Kubernetes.Path.RbacAuthorization.V1.Namespace.RoleBinding {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.RbacV1RoleBinding {
        try await self.contract.rbacAuthorization.v1.namespaces.roleBindings.get(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Request.GetQuery(pretty: pretty)
        )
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.RbacV1RoleBinding {
        try await self.contract.rbacAuthorization.v1.namespaces.roleBindings.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Request.Replace(roleRef: roleRef, apiVersion: apiVersion, kind: kind, metadata: metadata, subjects: subjects)
        ).body
    }

    public func patch(
        _ query: KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> Kubernetes.RbacV1RoleBinding {
        try await self.contract.rbacAuthorization.v1.namespaces.roleBindings.patch(namespace: self.namespace, name: self.name, query, request).body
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.RbacV1RoleBindingDeletion {
        try await self.contract.rbacAuthorization.v1.namespaces.roleBindings.delete(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Request.Delete(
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
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.RbacV1RoleBinding> {
        try await self.contract.rbacAuthorization.v1.namespaces.roleBindings.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Request.Replace(roleRef: roleRef, apiVersion: apiVersion, kind: kind, metadata: metadata, subjects: subjects)
        )
    }

    public func patchReply(
        _ query: KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.RbacV1RoleBinding> {
        try await self.contract.rbacAuthorization.v1.namespaces.roleBindings.patch(namespace: self.namespace, name: self.name, query, request)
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
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.RbacV1RoleBindingDeletion> {
        try await self.contract.rbacAuthorization.v1.namespaces.roleBindings.delete(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts8.RbacAuthorization.V1.Namespaces.RoleBindings.Request.Delete(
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
