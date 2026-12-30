import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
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

extension KubernetesContracts4.Authorization.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Namespaces: Namespaces.Interface, Sendable {
        public protocol Interface {
            func localSubjectAccessReviews(
                namespace: String,
                _ query: KubernetesContracts4.Authorization.V1.Namespaces.Request.LocalSubjectAccessReviewsQuery,
                _ request: KubernetesContracts4.Authorization.V1.Namespaces.Request.LocalSubjectAccessReviews
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.AuthorizationV1LocalSubjectAccessReview>
        }
    }
}

extension KubernetesContracts4.Authorization.V1.Namespaces: HTTP.Interface {}

extension KubernetesContracts4.Authorization.V1.Namespaces.LocalSubjectAccessReviews: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "apis/authorization.k8s.io/v1/namespaces"
        \.namespace
        "localsubjectaccessreviews"
        HTTP.Query.form(KubernetesContracts4.Authorization.V1.Namespaces.Request.LocalSubjectAccessReviewsQuery.self)
        HTTP.Body.json(KubernetesContracts4.Authorization.V1.Namespaces.Request.LocalSubjectAccessReviews.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.AuthorizationV1LocalSubjectAccessReview.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.AuthorizationV1LocalSubjectAccessReview.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts4.Authorization.V1.Namespaces {
    public enum Request {}
}

extension KubernetesContracts4.Authorization.V1.Namespaces.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct LocalSubjectAccessReviewsQuery: Hashable, Sendable, Form.Coded {
        @Named("dryRun")
        public var dryRun: String?
        @Named("fieldManager")
        public var fieldManager: String?
        @Named("fieldValidation")
        public var fieldValidation: String?
        public var pretty: String?

        public init(dryRun: String? = nil, fieldManager: String? = nil, fieldValidation: String? = nil, pretty: String? = nil) {
            self.dryRun = dryRun
            self.fieldManager = fieldManager
            self.fieldValidation = fieldValidation
            self.pretty = pretty
        }
    }
}

extension KubernetesContracts4.Authorization.V1.Namespaces.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LocalSubjectAccessReviews: Hashable, Sendable, JSON.Coded {
        public var spec: Kubernetes.AuthorizationV1SubjectAccessReviewSpec
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        public var status: Kubernetes.AuthorizationV1SubjectAccessReviewStatus?

        @inline(never)
        public init(
            spec: Kubernetes.AuthorizationV1SubjectAccessReviewSpec,
            apiVersion: String? = nil,
            kind: String? = nil,
            metadata: Kubernetes.MetaV1ObjectMeta? = nil,
            status: Kubernetes.AuthorizationV1SubjectAccessReviewStatus? = nil
        ) {
            self.spec = spec
            self.apiVersion = apiVersion
            self.kind = kind
            self.metadata = metadata
            self.status = status
        }
    }
}
