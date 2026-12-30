public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
public import Kubernetes_Contracts_8
public import Kubernetes_Types_1

extension Kubernetes.Path.Scheduling.V1alpha3.Namespace {
    public struct Workload: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
        package let name: String
    }
}

extension Kubernetes.Path.Scheduling.V1alpha3.Namespace {
    public func workload(_ name: String) -> Kubernetes.Path.Scheduling.V1alpha3.Namespace.Workload { .init(contract: contract, namespace: namespace, name: name) }
}

extension Kubernetes.Path.Scheduling.V1alpha3.Namespace.Workload {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.SchedulingV1alpha3Workload {
        try await self.contract.scheduling.v1alpha3.namespaces.workloads.get(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts8.Scheduling.V1alpha3.Namespaces.Workloads.Request.GetQuery(pretty: pretty)
        )
    }

    public func replace(
        spec: Kubernetes.SchedulingV1alpha3WorkloadSpec,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.SchedulingV1alpha3Workload {
        try await self.contract.scheduling.v1alpha3.namespaces.workloads.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts8.Scheduling.V1alpha3.Namespaces.Workloads.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts8.Scheduling.V1alpha3.Namespaces.Workloads.Request.Replace(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata)
        ).body
    }

    public func patch(
        _ query: KubernetesContracts8.Scheduling.V1alpha3.Namespaces.Workloads.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> Kubernetes.SchedulingV1alpha3Workload {
        try await self.contract.scheduling.v1alpha3.namespaces.workloads.patch(namespace: self.namespace, name: self.name, query, request).body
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.SchedulingV1alpha3WorkloadDeletion {
        try await self.contract.scheduling.v1alpha3.namespaces.workloads.delete(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts8.Scheduling.V1alpha3.Namespaces.Workloads.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts8.Scheduling.V1alpha3.Namespaces.Workloads.Request.Delete(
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
        spec: Kubernetes.SchedulingV1alpha3WorkloadSpec,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.SchedulingV1alpha3Workload> {
        try await self.contract.scheduling.v1alpha3.namespaces.workloads.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts8.Scheduling.V1alpha3.Namespaces.Workloads.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts8.Scheduling.V1alpha3.Namespaces.Workloads.Request.Replace(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata)
        )
    }

    public func patchReply(
        _ query: KubernetesContracts8.Scheduling.V1alpha3.Namespaces.Workloads.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.SchedulingV1alpha3Workload> {
        try await self.contract.scheduling.v1alpha3.namespaces.workloads.patch(namespace: self.namespace, name: self.name, query, request)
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
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.SchedulingV1alpha3WorkloadDeletion> {
        try await self.contract.scheduling.v1alpha3.namespaces.workloads.delete(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts8.Scheduling.V1alpha3.Namespaces.Workloads.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts8.Scheduling.V1alpha3.Namespaces.Workloads.Request.Delete(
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
