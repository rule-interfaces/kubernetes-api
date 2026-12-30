public import HTTP
public import HTTP_Router
public import HTTP_Router_Reply
public import Kubernetes_Calls_1
public import Kubernetes_Contracts_5
public import Kubernetes_Types_1

extension Kubernetes.Path.Certificates.V1beta1.Namespace.PodCertificateRequest {
    public struct Status: Sendable {
        package let contract: KubernetesContracts.API
        package let namespace: String
        package let name: String
    }
}

extension Kubernetes.Path.Certificates.V1beta1.Namespace.PodCertificateRequest {
    public var status: Kubernetes.Path.Certificates.V1beta1.Namespace.PodCertificateRequest.Status { .init(contract: contract, namespace: namespace, name: name) }
}

extension Kubernetes.Path.Certificates.V1beta1.Namespace.PodCertificateRequest.Status {
    public func get(pretty: String? = nil) async throws(Kubernetes.Failure) -> Kubernetes.CertificatesV1beta1PodCertificateRequest {
        try await self.contract.certificates.v1beta1.namespaces.podCertificateRequests.status.get(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts5.Certificates.V1beta1.Namespaces.PodCertificateRequests.Status.Request.GetQuery(pretty: pretty)
        )
    }

    public func replace(
        spec: Kubernetes.CertificatesV1beta1PodCertificateRequestSpec,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        status: Kubernetes.CertificatesV1beta1PodCertificateRequestStatus? = nil
    ) async throws(Kubernetes.Failure) -> Kubernetes.CertificatesV1beta1PodCertificateRequest {
        try await self.contract.certificates.v1beta1.namespaces.podCertificateRequests.status.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts5.Certificates.V1beta1.Namespaces.PodCertificateRequests.Status.Request.ReplaceQuery(
                pretty: pretty,
                dryRun: dryRun,
                fieldManager: fieldManager,
                fieldValidation: fieldValidation
            ),
            KubernetesContracts5.Certificates.V1beta1.Namespaces.PodCertificateRequests.Status.Request.Replace(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata, status: status)
        ).body
    }

    public func patch(
        _ query: KubernetesContracts5.Certificates.V1beta1.Namespaces.PodCertificateRequests.Status.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> Kubernetes.CertificatesV1beta1PodCertificateRequest {
        try await self.contract.certificates.v1beta1.namespaces.podCertificateRequests.status.patch(namespace: self.namespace, name: self.name, query, request).body
    }

    public func replaceReply(
        spec: Kubernetes.CertificatesV1beta1PodCertificateRequestSpec,
        pretty: String? = nil,
        dryRun: String? = nil,
        fieldManager: String? = nil,
        fieldValidation: String? = nil,
        apiVersion: String? = nil,
        kind: String? = nil,
        metadata: Kubernetes.MetaV1ObjectMeta? = nil,
        status: Kubernetes.CertificatesV1beta1PodCertificateRequestStatus? = nil
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CertificatesV1beta1PodCertificateRequest> {
        try await self.contract.certificates.v1beta1.namespaces.podCertificateRequests.status.replace(
            namespace: self.namespace,
            name: self.name,
            KubernetesContracts5.Certificates.V1beta1.Namespaces.PodCertificateRequests.Status.Request.ReplaceQuery(
                pretty: pretty,
                dryRun: dryRun,
                fieldManager: fieldManager,
                fieldValidation: fieldValidation
            ),
            KubernetesContracts5.Certificates.V1beta1.Namespaces.PodCertificateRequests.Status.Request.Replace(spec: spec, apiVersion: apiVersion, kind: kind, metadata: metadata, status: status)
        )
    }

    public func patchReply(
        _ query: KubernetesContracts5.Certificates.V1beta1.Namespaces.PodCertificateRequests.Status.Request.PatchQuery,
        _ request: HTTP.Body.Media
    ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CertificatesV1beta1PodCertificateRequest> {
        try await self.contract.certificates.v1beta1.namespaces.podCertificateRequests.status.patch(namespace: self.namespace, name: self.name, query, request)
    }
}
