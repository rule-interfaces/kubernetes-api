public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
public import Kubernetes_Contracts_5
public import Kubernetes_Types_1

extension Kubernetes.Path.Certificates.V1.CertificateSigningRequest {
    public struct Status: Sendable {
        package let contract: KubernetesContracts.API
        package let name: String
    }
}

extension Kubernetes.Path.Certificates.V1.CertificateSigningRequest {
    public var status: Kubernetes.Path.Certificates.V1.CertificateSigningRequest.Status { .init(contract: contract, name: name) }
}

extension Kubernetes.Path.Certificates.V1.CertificateSigningRequest.Status {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.CertificatesV1CertificateSigningRequest {
        try await self.contract.certificates.v1.certificateSigningRequests.status.get(
            name: self.name,
            KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Status.Request.GetQuery(pretty: pretty)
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
        try await self.contract.certificates.v1.certificateSigningRequests.status.replace(
            name: self.name,
            KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Status.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Status.Request.Replace(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata, status: status)
        ).body
    }

    public func patch(
        _ query: KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Status.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> Kubernetes.CertificatesV1CertificateSigningRequest {
        try await self.contract.certificates.v1.certificateSigningRequests.status.patch(name: self.name, query, request).body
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
        try await self.contract.certificates.v1.certificateSigningRequests.status.replace(
            name: self.name,
            KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Status.Request.ReplaceQuery(pretty: pretty, dryRun: dryRun, fieldManager: fieldManager, fieldValidation: fieldValidation),
            KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Status.Request.Replace(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata, status: status)
        )
    }

    public func patchReply(
        _ query: KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Status.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CertificatesV1CertificateSigningRequest> {
        try await self.contract.certificates.v1.certificateSigningRequests.status.patch(name: self.name, query, request)
    }
}
