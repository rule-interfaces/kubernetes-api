public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
public import Kubernetes_Contracts_8
public import Kubernetes_Types_1

extension Kubernetes.Path.Scheduling.V1 {
    public struct PriorityClass: Sendable {
        package let contract: KubernetesContracts.API
        package let name: String
    }
}

extension Kubernetes.Path.Scheduling.V1 {
    public func priorityClass(_ name: String) -> Kubernetes.Path.Scheduling.V1.PriorityClass { .init(contract: contract, name: name) }
}

extension Kubernetes.Path.Scheduling.V1.PriorityClass {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.SchedulingV1PriorityClass {
        try await self.contract.scheduling.v1.priorityClasses.get(name: self.name, KubernetesContracts8.Scheduling.V1.PriorityClasses.Request.GetQuery(pretty: pretty))
    }

    public func replace(
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        description: String? = nil,
        globalDefault: Bool? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        preemptionPolicy: String? = nil,
        value: Int32? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.SchedulingV1PriorityClass {
        try await self.contract.scheduling.v1.priorityClasses.replace(
            name: self.name,
            KubernetesContracts8.Scheduling.V1.PriorityClasses.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts8.Scheduling.V1.PriorityClasses.Request.Replace(
                apiVersion: apiVersion,
                description: description,
                globalDefault: globalDefault,
                kind: kind,
                metadata: metadata,
                preemptionPolicy: preemptionPolicy,
                value: value
            )
        ).body
    }

    public func patch(
        _ query: KubernetesContracts8.Scheduling.V1.PriorityClasses.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> Kubernetes.SchedulingV1PriorityClass {
        try await self.contract.scheduling.v1.priorityClasses.patch(name: self.name, query, request).body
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.SchedulingV1PriorityClassDeletion {
        try await self.contract.scheduling.v1.priorityClasses.delete(
            name: self.name,
            KubernetesContracts8.Scheduling.V1.PriorityClasses.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts8.Scheduling.V1.PriorityClasses.Request.Delete(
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
        description: String? = nil,
        globalDefault: Bool? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        preemptionPolicy: String? = nil,
        value: Int32? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.SchedulingV1PriorityClass> {
        try await self.contract.scheduling.v1.priorityClasses.replace(
            name: self.name,
            KubernetesContracts8.Scheduling.V1.PriorityClasses.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts8.Scheduling.V1.PriorityClasses.Request.Replace(
                apiVersion: apiVersion,
                description: description,
                globalDefault: globalDefault,
                kind: kind,
                metadata: metadata,
                preemptionPolicy: preemptionPolicy,
                value: value
            )
        )
    }

    public func patchReply(
        _ query: KubernetesContracts8.Scheduling.V1.PriorityClasses.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.SchedulingV1PriorityClass> {
        try await self.contract.scheduling.v1.priorityClasses.patch(name: self.name, query, request)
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
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.SchedulingV1PriorityClassDeletion> {
        try await self.contract.scheduling.v1.priorityClasses.delete(
            name: self.name,
            KubernetesContracts8.Scheduling.V1.PriorityClasses.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts8.Scheduling.V1.PriorityClasses.Request.Delete(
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
