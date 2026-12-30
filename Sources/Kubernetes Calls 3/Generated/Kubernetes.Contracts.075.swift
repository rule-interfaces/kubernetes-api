public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
public import Kubernetes_Contracts_6
public import Kubernetes_Types_1

extension Kubernetes.Path.Coordination.V1.Namespace {
    public struct Lease: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
        package let name: String
    }
}

extension Kubernetes.Path.Coordination.V1.Namespace {
    public func lease(_ name: String) -> Kubernetes.Path.Coordination.V1.Namespace.Lease { .init(contract: contract, namespace: namespace, name: name) }
}

extension Kubernetes.Path.Coordination.V1.Namespace.Lease {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.CoordinationV1Lease {
        try await self.contract.coordination.v1.namespaces.leases.get(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts6.Coordination.V1.Namespaces.Leases.Request.GetQuery(pretty: pretty)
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
        spec: Kubernetes.CoordinationV1LeaseSpec? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.CoordinationV1Lease {
        try await self.contract.coordination.v1.namespaces.leases.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts6.Coordination.V1.Namespaces.Leases.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts6.Coordination.V1.Namespaces.Leases.Request.Replace(apiVersion: apiVersion, kind: kind, metadata: metadata, spec: spec)
        ).body
    }

    public func patch(
        _ query: KubernetesContracts6.Coordination.V1.Namespaces.Leases.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> Kubernetes.CoordinationV1Lease {
        try await self.contract.coordination.v1.namespaces.leases.patch(namespace: self.namespace, name: self.name, query, request).body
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.CoordinationV1LeaseDeletion {
        try await self.contract.coordination.v1.namespaces.leases.delete(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts6.Coordination.V1.Namespaces.Leases.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts6.Coordination.V1.Namespaces.Leases.Request.Delete(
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
        spec: Kubernetes.CoordinationV1LeaseSpec? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CoordinationV1Lease> {
        try await self.contract.coordination.v1.namespaces.leases.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts6.Coordination.V1.Namespaces.Leases.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts6.Coordination.V1.Namespaces.Leases.Request.Replace(apiVersion: apiVersion, kind: kind, metadata: metadata, spec: spec)
        )
    }

    public func patchReply(
        _ query: KubernetesContracts6.Coordination.V1.Namespaces.Leases.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CoordinationV1Lease> {
        try await self.contract.coordination.v1.namespaces.leases.patch(namespace: self.namespace, name: self.name, query, request)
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
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CoordinationV1LeaseDeletion> {
        try await self.contract.coordination.v1.namespaces.leases.delete(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts6.Coordination.V1.Namespaces.Leases.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts6.Coordination.V1.Namespaces.Leases.Request.Delete(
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
