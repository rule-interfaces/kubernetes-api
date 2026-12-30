public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
public import Kubernetes_Contracts_5
public import Kubernetes_Types_1

extension Kubernetes.Path.Certificates.V1.CertificateSigningRequest {
    public struct Approval: Sendable {
        package let contract: KubernetesContracts.API
        package let name: String
    }
}

extension Kubernetes.Path.Certificates.V1.CertificateSigningRequest {
    public var approval: Kubernetes.Path.Certificates.V1.CertificateSigningRequest.Approval { .init(contract: contract, name: name) }
}

extension Kubernetes.Path.Certificates.V1.CertificateSigningRequest.Approval {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.CertificatesV1CertificateSigningRequest {
        try await self.contract.certificates.v1.certificateSigningRequests.approval.get(
            name: self.name,
            KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Approval.Request.GetQuery(pretty: pretty)
        )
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
        try await self.contract.certificates.v1.certificateSigningRequests.approval.replace(
            name: self.name,
            KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Approval.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Approval.Request.Replace(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata, status: status)
        ).body
    }

    public func patch(
        _ query: KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Approval.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> Kubernetes.CertificatesV1CertificateSigningRequest {
        try await self.contract.certificates.v1.certificateSigningRequests.approval.patch(name: self.name, query, request).body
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
        try await self.contract.certificates.v1.certificateSigningRequests.approval.replace(
            name: self.name,
            KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Approval.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Approval.Request.Replace(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata, status: status)
        )
    }

    public func patchReply(
        _ query: KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Approval.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CertificatesV1CertificateSigningRequest> {
        try await self.contract.certificates.v1.certificateSigningRequests.approval.patch(name: self.name, query, request)
    }
}
