public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
public import Kubernetes_Calls_4
import Kubernetes_Contracts_10
public import Kubernetes_Contracts_3
public import Kubernetes_Types_1

extension Kubernetes.Path.Resource.V1beta2 {
    public struct DeviceTaintRule: Sendable {
        package let contract: KubernetesContracts.API
        package let name: String
    }
}

extension Kubernetes.Path.Resource.V1beta2 {
    public func deviceTaintRule(_ name: String) -> Kubernetes.Path.Resource.V1beta2.DeviceTaintRule { .init(contract: contract, name: name) }
}

extension Kubernetes.Path.Resource.V1beta2.DeviceTaintRule {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.ResourceV1beta2DeviceTaintRule {
        try await self.contract.resource.v1beta2.deviceTaintRules.get(name: self.name, KubernetesContracts3.Resource.V1beta2.DeviceTaintRules.Request.GetQuery(pretty: pretty))
    }

    public func replace(
        spec: Kubernetes.ResourceV1beta2DeviceTaintRuleSpec,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        status: Kubernetes.ResourceV1beta2DeviceTaintRuleStatus? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.ResourceV1beta2DeviceTaintRule {
        try await self.contract.resource.v1beta2.deviceTaintRules.replace(
            name: self.name,
            KubernetesContracts3.Resource.V1beta2.DeviceTaintRules.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts3.Resource.V1beta2.DeviceTaintRules.Request.Replace(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata, status: status)
        ).body
    }

    public func patch(
        _ query: KubernetesContracts3.Resource.V1beta2.DeviceTaintRules.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> Kubernetes.ResourceV1beta2DeviceTaintRule {
        try await self.contract.resource.v1beta2.deviceTaintRules.patch(name: self.name, query, request).body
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.ResourceV1beta2DeviceTaintRule {
        try await self.contract.resource.v1beta2.deviceTaintRules.delete(
            name: self.name,
            KubernetesContracts3.Resource.V1beta2.DeviceTaintRules.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts3.Resource.V1beta2.DeviceTaintRules.Request.Delete(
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
        spec: Kubernetes.ResourceV1beta2DeviceTaintRuleSpec,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        status: Kubernetes.ResourceV1beta2DeviceTaintRuleStatus? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.ResourceV1beta2DeviceTaintRule> {
        try await self.contract.resource.v1beta2.deviceTaintRules.replace(
            name: self.name,
            KubernetesContracts3.Resource.V1beta2.DeviceTaintRules.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts3.Resource.V1beta2.DeviceTaintRules.Request.Replace(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata, status: status)
        )
    }

    public func patchReply(
        _ query: KubernetesContracts3.Resource.V1beta2.DeviceTaintRules.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.ResourceV1beta2DeviceTaintRule> {
        try await self.contract.resource.v1beta2.deviceTaintRules.patch(name: self.name, query, request)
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
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.ResourceV1beta2DeviceTaintRule> {
        try await self.contract.resource.v1beta2.deviceTaintRules.delete(
            name: self.name,
            KubernetesContracts3.Resource.V1beta2.DeviceTaintRules.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts3.Resource.V1beta2.DeviceTaintRules.Request.Delete(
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
