public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
public import Kubernetes_Contracts_5
public import Kubernetes_Types_1

extension Kubernetes.Path.Batch.V1.Namespace {
    public struct CronJob: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
        package let name: String
    }
}

extension Kubernetes.Path.Batch.V1.Namespace {
    public func cronJob(_ name: String) -> Kubernetes.Path.Batch.V1.Namespace.CronJob { .init(contract: contract, namespace: namespace, name: name) }
}

extension Kubernetes.Path.Batch.V1.Namespace.CronJob {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.BatchV1CronJob {
        try await self.contract.batch.v1.namespaces.cronJobs.get(namespace: self.namespace, name: self.name, KubernetesContracts5.Batch.V1.Namespaces.CronJobs.Request.GetQuery(pretty: pretty))
    }

    public func replace(
        spec: Kubernetes.BatchV1CronJobSpec,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        status: Kubernetes.BatchV1CronJobStatus? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.BatchV1CronJob {
        try await self.contract.batch.v1.namespaces.cronJobs.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts5.Batch.V1.Namespaces.CronJobs.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts5.Batch.V1.Namespaces.CronJobs.Request.Replace(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata, status: status)
        ).body
    }

    public func patch(_ query: KubernetesContracts5.Batch.V1.Namespaces.CronJobs.Request.PatchQuery, _ request: HTTP.Body.Media) async throws(Kubernetes.Failure) -> Kubernetes.BatchV1CronJob {
        try await self.contract.batch.v1.namespaces.cronJobs.patch(namespace: self.namespace, name: self.name, query, request).body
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.BatchV1CronJobDeletion {
        try await self.contract.batch.v1.namespaces.cronJobs.delete(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts5.Batch.V1.Namespaces.CronJobs.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts5.Batch.V1.Namespaces.CronJobs.Request.Delete(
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
        spec: Kubernetes.BatchV1CronJobSpec,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        status: Kubernetes.BatchV1CronJobStatus? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.BatchV1CronJob> {
        try await self.contract.batch.v1.namespaces.cronJobs.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts5.Batch.V1.Namespaces.CronJobs.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts5.Batch.V1.Namespaces.CronJobs.Request.Replace(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata, status: status)
        )
    }

    public func patchReply(
        _ query: KubernetesContracts5.Batch.V1.Namespaces.CronJobs.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.BatchV1CronJob> {
        try await self.contract.batch.v1.namespaces.cronJobs.patch(namespace: self.namespace, name: self.name, query, request)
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
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.BatchV1CronJobDeletion> {
        try await self.contract.batch.v1.namespaces.cronJobs.delete(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts5.Batch.V1.Namespaces.CronJobs.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts5.Batch.V1.Namespaces.CronJobs.Request.Delete(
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
