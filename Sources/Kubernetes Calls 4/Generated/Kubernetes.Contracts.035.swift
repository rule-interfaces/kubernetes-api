public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
public import Kubernetes_Contracts_7
public import Kubernetes_Types_1

extension Kubernetes.Path.Networking.V1.Namespace {
    public struct NetworkPolicy: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
        package let name: String
    }
}

extension Kubernetes.Path.Networking.V1.Namespace {
    public func networkPolicy(_ name: String) -> Kubernetes.Path.Networking.V1.Namespace.NetworkPolicy { .init(contract: contract, namespace: namespace, name: name) }
}

extension Kubernetes.Path.Networking.V1.Namespace.NetworkPolicy {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.NetworkingV1NetworkPolicy {
        try await self.contract.networking.v1.namespaces.networkPolicies.get(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts7.Networking.V1.Namespaces.NetworkPolicies.Request.GetQuery(pretty: pretty)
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
        spec: Kubernetes.NetworkingV1NetworkPolicySpec? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.NetworkingV1NetworkPolicy {
        try await self.contract.networking.v1.namespaces.networkPolicies.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts7.Networking.V1.Namespaces.NetworkPolicies.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts7.Networking.V1.Namespaces.NetworkPolicies.Request.Replace(apiVersion: apiVersion, kind: kind, metadata: metadata, spec: spec)
        ).body
    }

    public func patch(
        _ query: KubernetesContracts7.Networking.V1.Namespaces.NetworkPolicies.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> Kubernetes.NetworkingV1NetworkPolicy {
        try await self.contract.networking.v1.namespaces.networkPolicies.patch(namespace: self.namespace, name: self.name, query, request).body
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.NetworkingV1NetworkPolicyDeletion {
        try await self.contract.networking.v1.namespaces.networkPolicies.delete(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts7.Networking.V1.Namespaces.NetworkPolicies.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts7.Networking.V1.Namespaces.NetworkPolicies.Request.Delete(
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
        spec: Kubernetes.NetworkingV1NetworkPolicySpec? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.NetworkingV1NetworkPolicy> {
        try await self.contract.networking.v1.namespaces.networkPolicies.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts7.Networking.V1.Namespaces.NetworkPolicies.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts7.Networking.V1.Namespaces.NetworkPolicies.Request.Replace(apiVersion: apiVersion, kind: kind, metadata: metadata, spec: spec)
        )
    }

    public func patchReply(
        _ query: KubernetesContracts7.Networking.V1.Namespaces.NetworkPolicies.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.NetworkingV1NetworkPolicy> {
        try await self.contract.networking.v1.namespaces.networkPolicies.patch(namespace: self.namespace, name: self.name, query, request)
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
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.NetworkingV1NetworkPolicyDeletion> {
        try await self.contract.networking.v1.namespaces.networkPolicies.delete(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts7.Networking.V1.Namespaces.NetworkPolicies.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts7.Networking.V1.Namespaces.NetworkPolicies.Request.Delete(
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
