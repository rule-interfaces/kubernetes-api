public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
public import Kubernetes_Contracts_7
public import Kubernetes_Types_1

extension Kubernetes.Path.Policy.V1.Namespace {
    public struct PodDisruptionBudget: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
        package let name: String
    }
}

extension Kubernetes.Path.Policy.V1.Namespace {
    public func podDisruptionBudget(_ name: String) -> Kubernetes.Path.Policy.V1.Namespace.PodDisruptionBudget { .init(contract: contract, namespace: namespace, name: name) }
}

extension Kubernetes.Path.Policy.V1.Namespace.PodDisruptionBudget {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.PolicyV1PodDisruptionBudget {
        try await self.contract.policy.v1.namespaces.podDisruptionBudgets.get(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts7.Policy.V1.Namespaces.PodDisruptionBudgets.Request.GetQuery(pretty: pretty)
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
        spec: Kubernetes.PolicyV1PodDisruptionBudgetSpec? = nil,
        status: Kubernetes.PolicyV1PodDisruptionBudgetStatus? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.PolicyV1PodDisruptionBudget {
        try await self.contract.policy.v1.namespaces.podDisruptionBudgets.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts7.Policy.V1.Namespaces.PodDisruptionBudgets.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts7.Policy.V1.Namespaces.PodDisruptionBudgets.Request.Replace(apiVersion: apiVersion, kind: kind, metadata: metadata, spec: spec, status: status)
        ).body
    }

    public func patch(
        _ query: KubernetesContracts7.Policy.V1.Namespaces.PodDisruptionBudgets.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> Kubernetes.PolicyV1PodDisruptionBudget {
        try await self.contract.policy.v1.namespaces.podDisruptionBudgets.patch(namespace: self.namespace, name: self.name, query, request).body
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.PolicyV1PodDisruptionBudgetDeletion {
        try await self.contract.policy.v1.namespaces.podDisruptionBudgets.delete(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts7.Policy.V1.Namespaces.PodDisruptionBudgets.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts7.Policy.V1.Namespaces.PodDisruptionBudgets.Request.Delete(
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
        spec: Kubernetes.PolicyV1PodDisruptionBudgetSpec? = nil,
        status: Kubernetes.PolicyV1PodDisruptionBudgetStatus? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.PolicyV1PodDisruptionBudget> {
        try await self.contract.policy.v1.namespaces.podDisruptionBudgets.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts7.Policy.V1.Namespaces.PodDisruptionBudgets.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts7.Policy.V1.Namespaces.PodDisruptionBudgets.Request.Replace(apiVersion: apiVersion, kind: kind, metadata: metadata, spec: spec, status: status)
        )
    }

    public func patchReply(
        _ query: KubernetesContracts7.Policy.V1.Namespaces.PodDisruptionBudgets.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.PolicyV1PodDisruptionBudget> {
        try await self.contract.policy.v1.namespaces.podDisruptionBudgets.patch(namespace: self.namespace, name: self.name, query, request)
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
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.PolicyV1PodDisruptionBudgetDeletion> {
        try await self.contract.policy.v1.namespaces.podDisruptionBudgets.delete(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts7.Policy.V1.Namespaces.PodDisruptionBudgets.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts7.Policy.V1.Namespaces.PodDisruptionBudgets.Request.Delete(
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
