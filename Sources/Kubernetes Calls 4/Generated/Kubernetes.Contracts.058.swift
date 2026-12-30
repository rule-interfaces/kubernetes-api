public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
public import Kubernetes_Contracts_7
public import Kubernetes_Types_1

extension Kubernetes.Path.Policy.V1.Namespace.PodDisruptionBudget {
    public struct Status: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
        package let name: String
    }
}

extension Kubernetes.Path.Policy.V1.Namespace.PodDisruptionBudget {
    public var status: Kubernetes.Path.Policy.V1.Namespace.PodDisruptionBudget.Status { .init(contract: contract, namespace: namespace, name: name) }
}

extension Kubernetes.Path.Policy.V1.Namespace.PodDisruptionBudget.Status {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.PolicyV1PodDisruptionBudget {
        try await self.contract.policy.v1.namespaces.podDisruptionBudgets.status.get(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts7.Policy.V1.Namespaces.PodDisruptionBudgets.Status.Request.GetQuery(pretty: pretty)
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
        try await self.contract.policy.v1.namespaces.podDisruptionBudgets.status.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts7.Policy.V1.Namespaces.PodDisruptionBudgets.Status.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts7.Policy.V1.Namespaces.PodDisruptionBudgets.Status.Request.Replace(apiVersion: apiVersion, kind: kind, metadata: metadata, spec: spec, status: status)
        ).body
    }

    public func patch(
        _ query: KubernetesContracts7.Policy.V1.Namespaces.PodDisruptionBudgets.Status.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> Kubernetes.PolicyV1PodDisruptionBudget {
        try await self.contract.policy.v1.namespaces.podDisruptionBudgets.status.patch(namespace: self.namespace, name: self.name, query, request).body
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
        try await self.contract.policy.v1.namespaces.podDisruptionBudgets.status.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts7.Policy.V1.Namespaces.PodDisruptionBudgets.Status.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts7.Policy.V1.Namespaces.PodDisruptionBudgets.Status.Request.Replace(apiVersion: apiVersion, kind: kind, metadata: metadata, spec: spec, status: status)
        )
    }

    public func patchReply(
        _ query: KubernetesContracts7.Policy.V1.Namespaces.PodDisruptionBudgets.Status.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.PolicyV1PodDisruptionBudget> {
        try await self.contract.policy.v1.namespaces.podDisruptionBudgets.status.patch(namespace: self.namespace, name: self.name, query, request)
    }
}
