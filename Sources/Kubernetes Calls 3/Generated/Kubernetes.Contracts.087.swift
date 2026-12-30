public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
public import Kubernetes_Contracts_6
public import Kubernetes_Types_1

extension Kubernetes.Path.Coordination.V1alpha2.Namespace {
    public struct LeaseCandidate: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
        package let name: String
    }
}

extension Kubernetes.Path.Coordination.V1alpha2.Namespace {
    public func leaseCandidate(_ name: String) -> Kubernetes.Path.Coordination.V1alpha2.Namespace.LeaseCandidate { .init(contract: contract, namespace: namespace, name: name) }
}

extension Kubernetes.Path.Coordination.V1alpha2.Namespace.LeaseCandidate {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.CoordinationV1alpha2LeaseCandidate {
        try await self.contract.coordination.v1alpha2.namespaces.leaseCandidates.get(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts6.Coordination.V1alpha2.Namespaces.LeaseCandidates.Request.GetQuery(pretty: pretty)
        )
    }

    public func replace(
        spec: Kubernetes.CoordinationV1alpha2LeaseCandidateSpec,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.CoordinationV1alpha2LeaseCandidate {
        try await self.contract.coordination.v1alpha2.namespaces.leaseCandidates.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts6.Coordination.V1alpha2.Namespaces.LeaseCandidates.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts6.Coordination.V1alpha2.Namespaces.LeaseCandidates.Request.Replace(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata)
        ).body
    }

    public func patch(
        _ query: KubernetesContracts6.Coordination.V1alpha2.Namespaces.LeaseCandidates.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> Kubernetes.CoordinationV1alpha2LeaseCandidate {
        try await self.contract.coordination.v1alpha2.namespaces.leaseCandidates.patch(namespace: self.namespace, name: self.name, query, request).body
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.CoordinationV1alpha2LeaseCandidateDeletion {
        try await self.contract.coordination.v1alpha2.namespaces.leaseCandidates.delete(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts6.Coordination.V1alpha2.Namespaces.LeaseCandidates.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts6.Coordination.V1alpha2.Namespaces.LeaseCandidates.Request.Delete(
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
        spec: Kubernetes.CoordinationV1alpha2LeaseCandidateSpec,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CoordinationV1alpha2LeaseCandidate> {
        try await self.contract.coordination.v1alpha2.namespaces.leaseCandidates.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts6.Coordination.V1alpha2.Namespaces.LeaseCandidates.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts6.Coordination.V1alpha2.Namespaces.LeaseCandidates.Request.Replace(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata)
        )
    }

    public func patchReply(
        _ query: KubernetesContracts6.Coordination.V1alpha2.Namespaces.LeaseCandidates.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CoordinationV1alpha2LeaseCandidate> {
        try await self.contract.coordination.v1alpha2.namespaces.leaseCandidates.patch(namespace: self.namespace, name: self.name, query, request)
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
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CoordinationV1alpha2LeaseCandidateDeletion> {
        try await self.contract.coordination.v1alpha2.namespaces.leaseCandidates.delete(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts6.Coordination.V1alpha2.Namespaces.LeaseCandidates.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts6.Coordination.V1alpha2.Namespaces.LeaseCandidates.Request.Delete(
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
