import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Kubernetes_Types
public import Kubernetes_Types_1

extension KubernetesContracts5.Certificates.V1beta1.Namespaces.PodCertificateRequests {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func get(
                namespace: String,
                name: String,
                _ query: KubernetesContracts5.Certificates.V1beta1.Namespaces.PodCertificateRequests.Status.Request.GetQuery
            ) async throws(Kubernetes.Failure) -> Kubernetes.CertificatesV1beta1PodCertificateRequest
            func replace(
                namespace: String,
                name: String,
                _ query: KubernetesContracts5.Certificates.V1beta1.Namespaces.PodCertificateRequests.Status.Request.ReplaceQuery,
                _ request: KubernetesContracts5.Certificates.V1beta1.Namespaces.PodCertificateRequests.Status.Request.Replace
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CertificatesV1beta1PodCertificateRequest>
            func patch(
                namespace: String,
                name: String,
                _ query: KubernetesContracts5.Certificates.V1beta1.Namespaces.PodCertificateRequests.Status.Request.PatchQuery,
                _ request: HTTP.Body.Media
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CertificatesV1beta1PodCertificateRequest>
        }
    }
}

extension KubernetesContracts5.Certificates.V1beta1.Namespaces.PodCertificateRequests.Status: HTTP.Interface {}

extension KubernetesContracts5.Certificates.V1beta1.Namespaces.PodCertificateRequests.Status.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/certificates.k8s.io/v1beta1/namespaces"
        \.namespace
        "podcertificaterequests"
        \.name
        "status"
        HTTP.Query.form(KubernetesContracts5.Certificates.V1beta1.Namespaces.PodCertificateRequests.Status.Request.GetQuery.self)
    }
}

extension KubernetesContracts5.Certificates.V1beta1.Namespaces.PodCertificateRequests.Status.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "apis/certificates.k8s.io/v1beta1/namespaces"
        \.namespace
        "podcertificaterequests"
        \.name
        "status"
        HTTP.Query.form(KubernetesContracts5.Certificates.V1beta1.Namespaces.PodCertificateRequests.Status.Request.ReplaceQuery.self)
        HTTP.Body.json(KubernetesContracts5.Certificates.V1beta1.Namespaces.PodCertificateRequests.Status.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.CertificatesV1beta1PodCertificateRequest.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.CertificatesV1beta1PodCertificateRequest.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts5.Certificates.V1beta1.Namespaces.PodCertificateRequests.Status.Patch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "apis/certificates.k8s.io/v1beta1/namespaces"
        \.namespace
        "podcertificaterequests"
        \.name
        "status"
        HTTP.Query.form(KubernetesContracts5.Certificates.V1beta1.Namespaces.PodCertificateRequests.Status.Request.PatchQuery.self)
        HTTP.Body.Media.Coder()
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.CertificatesV1beta1PodCertificateRequest.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.CertificatesV1beta1PodCertificateRequest.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts5.Certificates.V1beta1.Namespaces.PodCertificateRequests.Status {
    public enum Request {}
}

extension KubernetesContracts5.Certificates.V1beta1.Namespaces.PodCertificateRequests.Status.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var pretty: String?

        public init(pretty: String? = nil) {
            self.pretty = pretty
        }
    }
}

extension KubernetesContracts5.Certificates.V1beta1.Namespaces.PodCertificateRequests.Status.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var pretty: String?
        @Named("dryRun")
        public var dryRun: String?
        @Named("fieldManager")
        public var fieldManager: String?
        @Named("fieldValidation")
        public var fieldValidation: String?

        public init(pretty: String? = nil, dryRun: String? = nil, fieldManager: String? = nil, fieldValidation: String? = nil) {
            self.pretty = pretty
            self.dryRun = dryRun
            self.fieldManager = fieldManager
            self.fieldValidation = fieldValidation
        }
    }
}

extension KubernetesContracts5.Certificates.V1beta1.Namespaces.PodCertificateRequests.Status.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var spec: Kubernetes.CertificatesV1beta1PodCertificateRequestSpec
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        public var status: Kubernetes.CertificatesV1beta1PodCertificateRequestStatus?

        public init(
            spec: Kubernetes.CertificatesV1beta1PodCertificateRequestSpec,
            apiVersion: String? = nil,
            kind: String? = nil,
            metadata: Kubernetes.MetaV1ObjectMeta? = nil,
            status: Kubernetes.CertificatesV1beta1PodCertificateRequestStatus? = nil
        ) {
            self.spec = spec
            self.apiVersion = apiVersion
            self.kind = kind
            self.metadata = metadata
            self.status = status
        }
    }
}

extension KubernetesContracts5.Certificates.V1beta1.Namespaces.PodCertificateRequests.Status.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PatchQuery: Hashable, Sendable, Form.Coded {
        public var pretty: String?
        @Named("dryRun")
        public var dryRun: String?
        @Named("fieldManager")
        public var fieldManager: String?
        @Named("fieldValidation")
        public var fieldValidation: String?
        public var force: Bool?

        public init(pretty: String? = nil, dryRun: String? = nil, fieldManager: String? = nil, fieldValidation: String? = nil, force: Bool? = nil) {
            self.pretty = pretty
            self.dryRun = dryRun
            self.fieldManager = fieldManager
            self.fieldValidation = fieldValidation
            self.force = force
        }
    }
}
