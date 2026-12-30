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

extension KubernetesContracts5.Certificates.V1.CertificateSigningRequests {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Approval: Approval.Interface, Sendable {
        public protocol Interface {
            func get(
                name: String,
                _ query: KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Approval.Request.GetQuery
            ) async throws(Kubernetes.Failure) -> Kubernetes.CertificatesV1CertificateSigningRequest
            func replace(
                name: String,
                _ query: KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Approval.Request.ReplaceQuery,
                _ request: KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Approval.Request.Replace
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CertificatesV1CertificateSigningRequest>
            func patch(
                name: String,
                _ query: KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Approval.Request.PatchQuery,
                _ request: HTTP.Body.Media
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CertificatesV1CertificateSigningRequest>
        }
    }
}

extension KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Approval: HTTP.Interface {}

extension KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Approval.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/certificates.k8s.io/v1/certificatesigningrequests"
        \.name
        "approval"
        HTTP.Query.form(KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Approval.Request.GetQuery.self)
    }
}

extension KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Approval.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "apis/certificates.k8s.io/v1/certificatesigningrequests"
        \.name
        "approval"
        HTTP.Query.form(KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Approval.Request.ReplaceQuery.self)
        HTTP.Body.json(KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Approval.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.CertificatesV1CertificateSigningRequest.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.CertificatesV1CertificateSigningRequest.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Approval.Patch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "apis/certificates.k8s.io/v1/certificatesigningrequests"
        \.name
        "approval"
        HTTP.Query.form(KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Approval.Request.PatchQuery.self)
        HTTP.Body.Media.Coder()
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.CertificatesV1CertificateSigningRequest.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.CertificatesV1CertificateSigningRequest.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Approval {
    public enum Request {}
}

extension KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Approval.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var pretty: String?

        public init(pretty: String? = nil) {
            self.pretty = pretty
        }
    }
}

extension KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Approval.Request {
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

extension KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Approval.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var spec: Kubernetes.CertificatesV1CertificateSigningRequestSpec
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        public var status: Kubernetes.CertificatesV1CertificateSigningRequestStatus?

        public init(
            spec: Kubernetes.CertificatesV1CertificateSigningRequestSpec,
            apiVersion: String? = nil,
            kind: String? = nil,
            metadata: Kubernetes.MetaV1ObjectMeta? = nil,
            status: Kubernetes.CertificatesV1CertificateSigningRequestStatus? = nil
        ) {
            self.spec = spec
            self.apiVersion = apiVersion
            self.kind = kind
            self.metadata = metadata
            self.status = status
        }
    }
}

extension KubernetesContracts5.Certificates.V1.CertificateSigningRequests.Approval.Request {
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
