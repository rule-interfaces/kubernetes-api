public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
public import Kubernetes_Contracts_3
public import Kubernetes_Types_1

extension Kubernetes.Path.Admissionregistration.V1 {
    public struct ValidatingAdmissionPolicyBinding: Sendable {
        package let contract: KubernetesContracts.API
        package let name: String
    }
}

extension Kubernetes.Path.Admissionregistration.V1 {
    public func validatingAdmissionPolicyBinding(_ name: String) -> Kubernetes.Path.Admissionregistration.V1.ValidatingAdmissionPolicyBinding { .init(contract: contract, name: name) }
}

extension Kubernetes.Path.Admissionregistration.V1.ValidatingAdmissionPolicyBinding {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.AdmissionregistrationV1ValidatingAdmissionPolicyBinding {
        try await self.contract.admissionregistration.v1.validatingAdmissionPolicyBindings.get(
            name: self.name,
            KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Request.GetQuery(pretty: pretty)
        )
    }

    public func replace(
        spec: Kubernetes.AdmissionregistrationV1ValidatingAdmissionPolicyBindingSpec,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.AdmissionregistrationV1ValidatingAdmissionPolicyBinding {
        try await self.contract.admissionregistration.v1.validatingAdmissionPolicyBindings.replace(
            name: self.name,
            KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Request.ReplaceQuery(
                pretty: pretty,
                dryRun: dryRun,
                fieldManager: fieldManager,
                fieldValidation: fieldValidation
            ),
            KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Request.Replace(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata)
        ).body
    }

    public func patch(
        _ query: KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> Kubernetes.AdmissionregistrationV1ValidatingAdmissionPolicyBinding {
        try await self.contract.admissionregistration.v1.validatingAdmissionPolicyBindings.patch(name: self.name, query, request).body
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.AdmissionregistrationV1ValidatingAdmissionPolicyBindingDeletion {
        try await self.contract.admissionregistration.v1.validatingAdmissionPolicyBindings.delete(
            name: self.name,
            KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Request.Delete(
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
        spec: Kubernetes.AdmissionregistrationV1ValidatingAdmissionPolicyBindingSpec,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.AdmissionregistrationV1ValidatingAdmissionPolicyBinding> {
        try await self.contract.admissionregistration.v1.validatingAdmissionPolicyBindings.replace(
            name: self.name,
            KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Request.ReplaceQuery(
                pretty: pretty,
                dryRun: dryRun,
                fieldManager: fieldManager,
                fieldValidation: fieldValidation
            ),
            KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Request.Replace(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata)
        )
    }

    public func patchReply(
        _ query: KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.AdmissionregistrationV1ValidatingAdmissionPolicyBinding> {
        try await self.contract.admissionregistration.v1.validatingAdmissionPolicyBindings.patch(name: self.name, query, request)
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
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.AdmissionregistrationV1ValidatingAdmissionPolicyBindingDeletion> {
        try await self.contract.admissionregistration.v1.validatingAdmissionPolicyBindings.delete(
            name: self.name,
            KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts3.Admissionregistration.V1.ValidatingAdmissionPolicyBindings.Request.Delete(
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
