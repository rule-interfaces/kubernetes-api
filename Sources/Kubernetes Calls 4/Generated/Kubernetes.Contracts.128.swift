public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
import Kubernetes_Contracts_10
public import Kubernetes_Contracts_2
public import Kubernetes_Types_1

extension Kubernetes.Path.Resource.V1alpha3.DeviceTaintRule {
    public struct Status: Sendable {
        package let contract: KubernetesContracts.API
        package let name: String
    }
}

extension Kubernetes.Path.Resource.V1alpha3.DeviceTaintRule {
    public var status: Kubernetes.Path.Resource.V1alpha3.DeviceTaintRule.Status { .init(contract: contract, name: name) }
}

extension Kubernetes.Path.Resource.V1alpha3.DeviceTaintRule.Status {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.ResourceV1alpha3DeviceTaintRule {
        try await self.contract.resource.v1alpha3.deviceTaintRules.status.get(name: self.name, KubernetesContracts2.Resource.V1alpha3.DeviceTaintRules.Status.Request.GetQuery(pretty: pretty))
    }

    public func replace(
        spec: Kubernetes.ResourceV1alpha3DeviceTaintRuleSpec,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        status: Kubernetes.ResourceV1alpha3DeviceTaintRuleStatus? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.ResourceV1alpha3DeviceTaintRule {
        try await self.contract.resource.v1alpha3.deviceTaintRules.status.replace(
            name: self.name,
            KubernetesContracts2.Resource.V1alpha3.DeviceTaintRules.Status.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts2.Resource.V1alpha3.DeviceTaintRules.Status.Request.Replace(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata, status: status)
        ).body
    }

    public func patch(
        _ query: KubernetesContracts2.Resource.V1alpha3.DeviceTaintRules.Status.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> Kubernetes.ResourceV1alpha3DeviceTaintRule {
        try await self.contract.resource.v1alpha3.deviceTaintRules.status.patch(name: self.name, query, request).body
    }

    public func replaceReply(
        spec: Kubernetes.ResourceV1alpha3DeviceTaintRuleSpec,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        status: Kubernetes.ResourceV1alpha3DeviceTaintRuleStatus? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.ResourceV1alpha3DeviceTaintRule> {
        try await self.contract.resource.v1alpha3.deviceTaintRules.status.replace(
            name: self.name,
            KubernetesContracts2.Resource.V1alpha3.DeviceTaintRules.Status.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts2.Resource.V1alpha3.DeviceTaintRules.Status.Request.Replace(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata, status: status)
        )
    }

    public func patchReply(
        _ query: KubernetesContracts2.Resource.V1alpha3.DeviceTaintRules.Status.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.ResourceV1alpha3DeviceTaintRule> {
        try await self.contract.resource.v1alpha3.deviceTaintRules.status.patch(name: self.name, query, request)
    }
}
