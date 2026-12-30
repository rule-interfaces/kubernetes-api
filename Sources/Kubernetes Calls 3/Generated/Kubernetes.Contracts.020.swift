public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
public import Kubernetes_Contracts_5
public import Kubernetes_Types_1

extension Kubernetes.Path.Batch.V1.Namespace {
    public struct Job: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
        package let name: String
    }
}

extension Kubernetes.Path.Batch.V1.Namespace {
    public func job(_ name: String) -> Kubernetes.Path.Batch.V1.Namespace.Job { .init(contract: contract, namespace: namespace, name: name) }
}

extension Kubernetes.Path.Batch.V1.Namespace.Job {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.BatchV1Job {
        try await self.contract.batch.v1.namespaces.jobs.get(namespace: self.namespace, name: self.name, KubernetesContracts5.Batch.V1.Namespaces.Jobs.Request.GetQuery(pretty: pretty))
    }

    public func replace(
        spec: Kubernetes.BatchV1JobSpec,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        status: Kubernetes.BatchV1JobStatus? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.BatchV1Job {
        try await self.contract.batch.v1.namespaces.jobs.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts5.Batch.V1.Namespaces.Jobs.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts5.Batch.V1.Namespaces.Jobs.Request.Replace(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata, status: status)
        ).body
    }

    public func patch(_ query: KubernetesContracts5.Batch.V1.Namespaces.Jobs.Request.PatchQuery, _ request: HTTP.Body.Media) async throws(Kubernetes.Failure) -> Kubernetes.BatchV1Job {
        try await self.contract.batch.v1.namespaces.jobs.patch(namespace: self.namespace, name: self.name, query, request).body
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.BatchV1JobDeletion {
        try await self.contract.batch.v1.namespaces.jobs.delete(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts5.Batch.V1.Namespaces.Jobs.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts5.Batch.V1.Namespaces.Jobs.Request.Delete(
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
        spec: Kubernetes.BatchV1JobSpec,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        status: Kubernetes.BatchV1JobStatus? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.BatchV1Job> {
        try await self.contract.batch.v1.namespaces.jobs.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts5.Batch.V1.Namespaces.Jobs.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts5.Batch.V1.Namespaces.Jobs.Request.Replace(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata, status: status)
        )
    }

    public func patchReply(
        _ query: KubernetesContracts5.Batch.V1.Namespaces.Jobs.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.BatchV1Job> {
        try await self.contract.batch.v1.namespaces.jobs.patch(namespace: self.namespace, name: self.name, query, request)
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
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.BatchV1JobDeletion> {
        try await self.contract.batch.v1.namespaces.jobs.delete(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts5.Batch.V1.Namespaces.Jobs.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts5.Batch.V1.Namespaces.Jobs.Request.Delete(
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
