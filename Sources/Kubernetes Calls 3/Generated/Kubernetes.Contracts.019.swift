public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
public import Kubernetes_Contracts_5
public import Kubernetes_Types_1

extension Kubernetes.Path.Batch.V1.Namespace.CronJob {
    public struct Status: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
        package let name: String
    }
}

extension Kubernetes.Path.Batch.V1.Namespace.CronJob {
    public var status: Kubernetes.Path.Batch.V1.Namespace.CronJob.Status { .init(contract: contract, namespace: namespace, name: name) }
}

extension Kubernetes.Path.Batch.V1.Namespace.CronJob.Status {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.BatchV1CronJob {
        try await self.contract.batch.v1.namespaces.cronJobs.status.get(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts5.Batch.V1.Namespaces.CronJobs.Status.Request.GetQuery(pretty: pretty)
        )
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
        try await self.contract.batch.v1.namespaces.cronJobs.status.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts5.Batch.V1.Namespaces.CronJobs.Status.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts5.Batch.V1.Namespaces.CronJobs.Status.Request.Replace(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata, status: status)
        ).body
    }

    public func patch(_ query: KubernetesContracts5.Batch.V1.Namespaces.CronJobs.Status.Request.PatchQuery, _ request: HTTP.Body.Media) async throws(Kubernetes.Failure) -> Kubernetes.BatchV1CronJob {
        try await self.contract.batch.v1.namespaces.cronJobs.status.patch(namespace: self.namespace, name: self.name, query, request).body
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
        try await self.contract.batch.v1.namespaces.cronJobs.status.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts5.Batch.V1.Namespaces.CronJobs.Status.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts5.Batch.V1.Namespaces.CronJobs.Status.Request.Replace(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata, status: status)
        )
    }

    public func patchReply(
        _ query: KubernetesContracts5.Batch.V1.Namespaces.CronJobs.Status.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.BatchV1CronJob> {
        try await self.contract.batch.v1.namespaces.cronJobs.status.patch(namespace: self.namespace, name: self.name, query, request)
    }
}
