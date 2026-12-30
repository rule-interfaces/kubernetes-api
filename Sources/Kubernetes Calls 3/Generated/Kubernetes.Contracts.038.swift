public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
public import Kubernetes_Contracts_5
public import Kubernetes_Types_1

extension Kubernetes.Path.Certificates.V1 {
    public struct CertificateSigningRequest: Sendable {
        package let contract: KubernetesContracts.API
        package let name: String
    }
}

extension Kubernetes.Path.Certificates.V1 {
    public func certificateSigningRequest(_ name: String) -> Kubernetes.Path.Certificates.V1.CertificateSigningRequest { .init(contract: contract, name: name) }
}

extension Kubernetes.Path.Certificates.V1.CertificateSigningRequest {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.CertificatesV1CertificateSigningRequest {
        try await self.contract.certificates.v1.certificateSigningRequests.get(name: self.name, KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Request.GetQuery(pretty: pretty))
    }

    public func replace(
        spec: Kubernetes.CertificatesV1CertificateSigningRequestSpec,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        status: Kubernetes.CertificatesV1CertificateSigningRequestStatus? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.CertificatesV1CertificateSigningRequest {
        try await self.contract.certificates.v1.certificateSigningRequests.replace(
            name: self.name,
            KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Request.Replace(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata, status: status)
        ).body
    }

    public func patch(
        _ query: KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> Kubernetes.CertificatesV1CertificateSigningRequest {
        try await self.contract.certificates.v1.certificateSigningRequests.patch(name: self.name, query, request).body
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
    ) async throws(Kubernetes.Failure) -> Kubernetes.CertificatesV1CertificateSigningRequestDeletion {
        try await self.contract.certificates.v1.certificateSigningRequests.delete(
            name: self.name,
            KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Request.Delete(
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
        spec: Kubernetes.CertificatesV1CertificateSigningRequestSpec,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        status: Kubernetes.CertificatesV1CertificateSigningRequestStatus? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CertificatesV1CertificateSigningRequest> {
        try await self.contract.certificates.v1.certificateSigningRequests.replace(
            name: self.name,
            KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Request.Replace(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata, status: status)
        )
    }

    public func patchReply(
        _ query: KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CertificatesV1CertificateSigningRequest> {
        try await self.contract.certificates.v1.certificateSigningRequests.patch(name: self.name, query, request)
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
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CertificatesV1CertificateSigningRequestDeletion> {
        try await self.contract.certificates.v1.certificateSigningRequests.delete(
            name: self.name,
            KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Request.DeleteQuery(pretty: pretty),
            KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Request.Delete(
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
