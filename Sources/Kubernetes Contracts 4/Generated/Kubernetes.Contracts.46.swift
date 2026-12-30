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

extension KubernetesContracts4.Authentication.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TokenReviews: TokenReviews.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: KubernetesContracts4.Authentication.V1.TokenReviews.Request.CreateQuery,
                _ request: KubernetesContracts4.Authentication.V1.TokenReviews.Request.Create
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.AuthenticationV1TokenReview>
        }
    }
}

extension KubernetesContracts4.Authentication.V1.TokenReviews: HTTP.Interface {}

extension KubernetesContracts4.Authentication.V1.TokenReviews.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "apis/authentication.k8s.io/v1/tokenreviews"
        HTTP.Query.form(KubernetesContracts4.Authentication.V1.TokenReviews.Request.CreateQuery.self)
        HTTP.Body.json(KubernetesContracts4.Authentication.V1.TokenReviews.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.AuthenticationV1TokenReview.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.AuthenticationV1TokenReview.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts4.Authentication.V1.TokenReviews {
    public enum Request {}
}

extension KubernetesContracts4.Authentication.V1.TokenReviews.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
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

extension KubernetesContracts4.Authentication.V1.TokenReviews.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var spec: Kubernetes.AuthenticationV1TokenReviewSpec
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        public var status: Kubernetes.AuthenticationV1TokenReviewStatus?

        public init(
            spec: Kubernetes.AuthenticationV1TokenReviewSpec,
            apiVersion: String? = nil,
            kind: String? = nil,
            metadata: Kubernetes.MetaV1ObjectMeta? = nil,
            status: Kubernetes.AuthenticationV1TokenReviewStatus? = nil
        ) {
            self.spec = spec
            self.apiVersion = apiVersion
            self.kind = kind
            self.metadata = metadata
            self.status = status
        }
    }
}
