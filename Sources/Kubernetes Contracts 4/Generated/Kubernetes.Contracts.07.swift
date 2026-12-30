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

extension KubernetesContracts4.Apiregistration.V1.ApiServices {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func get(name: String, _ query: KubernetesContracts4.Apiregistration.V1.ApiServices.Status.Request.GetQuery) async throws(Kubernetes.Failure) -> Kubernetes.ApiregistrationV1APIService
            func replace(
                name: String,
                _ query: KubernetesContracts4.Apiregistration.V1.ApiServices.Status.Request.ReplaceQuery,
                _ request: KubernetesContracts4.Apiregistration.V1.ApiServices.Status.Request.Replace
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.ApiregistrationV1APIService>
            func patch(
                name: String,
                _ query: KubernetesContracts4.Apiregistration.V1.ApiServices.Status.Request.PatchQuery,
                _ request: HTTP.Body.Media
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.ApiregistrationV1APIService>
        }
    }
}

extension KubernetesContracts4.Apiregistration.V1.ApiServices.Status: HTTP.Interface {}

extension KubernetesContracts4.Apiregistration.V1.ApiServices.Status.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/apiregistration.k8s.io/v1/apiservices"
        \.name
        "status"
        HTTP.Query.form(KubernetesContracts4.Apiregistration.V1.ApiServices.Status.Request.GetQuery.self)
    }
}

extension KubernetesContracts4.Apiregistration.V1.ApiServices.Status.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "apis/apiregistration.k8s.io/v1/apiservices"
        \.name
        "status"
        HTTP.Query.form(KubernetesContracts4.Apiregistration.V1.ApiServices.Status.Request.ReplaceQuery.self)
        HTTP.Body.json(KubernetesContracts4.Apiregistration.V1.ApiServices.Status.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.ApiregistrationV1APIService.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.ApiregistrationV1APIService.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts4.Apiregistration.V1.ApiServices.Status.Patch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "apis/apiregistration.k8s.io/v1/apiservices"
        \.name
        "status"
        HTTP.Query.form(KubernetesContracts4.Apiregistration.V1.ApiServices.Status.Request.PatchQuery.self)
        HTTP.Body.Media.Coder()
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.ApiregistrationV1APIService.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.ApiregistrationV1APIService.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts4.Apiregistration.V1.ApiServices.Status {
    public enum Request {}
}

extension KubernetesContracts4.Apiregistration.V1.ApiServices.Status.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var pretty: String?

        public init(pretty: String? = nil) {
            self.pretty = pretty
        }
    }
}

extension KubernetesContracts4.Apiregistration.V1.ApiServices.Status.Request {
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

extension KubernetesContracts4.Apiregistration.V1.ApiServices.Status.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        public var spec: Kubernetes.ApiregistrationV1APIServiceSpec?
        public var status: Kubernetes.ApiregistrationV1APIServiceStatus?

        public init(
            apiVersion: String? = nil,
            kind: String? = nil,
            metadata: Kubernetes.MetaV1ObjectMeta? = nil,
            spec: Kubernetes.ApiregistrationV1APIServiceSpec? = nil,
            status: Kubernetes.ApiregistrationV1APIServiceStatus? = nil
        ) {
            self.apiVersion = apiVersion
            self.kind = kind
            self.metadata = metadata
            self.spec = spec
            self.status = status
        }
    }
}

extension KubernetesContracts4.Apiregistration.V1.ApiServices.Status.Request {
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
