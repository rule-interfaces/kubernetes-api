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

extension KubernetesContracts4.Apiextensions.V1.CustomResourceDefinitions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func get(
                name: String,
                _ query: KubernetesContracts4.Apiextensions.V1.CustomResourceDefinitions.Status.Request.GetQuery
            ) async throws(Kubernetes.Failure) -> Kubernetes.ApiextensionsV1CustomResourceDefinition
            func replace(
                name: String,
                _ query: KubernetesContracts4.Apiextensions.V1.CustomResourceDefinitions.Status.Request.ReplaceQuery,
                _ request: KubernetesContracts4.Apiextensions.V1.CustomResourceDefinitions.Status.Request.Replace
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.ApiextensionsV1CustomResourceDefinition>
            func patch(
                name: String,
                _ query: KubernetesContracts4.Apiextensions.V1.CustomResourceDefinitions.Status.Request.PatchQuery,
                _ request: HTTP.Body.Media
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.ApiextensionsV1CustomResourceDefinition>
        }
    }
}

extension KubernetesContracts4.Apiextensions.V1.CustomResourceDefinitions.Status: HTTP.Interface {}

extension KubernetesContracts4.Apiextensions.V1.CustomResourceDefinitions.Status.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/apiextensions.k8s.io/v1/customresourcedefinitions"
        \.name
        "status"
        HTTP.Query.form(KubernetesContracts4.Apiextensions.V1.CustomResourceDefinitions.Status.Request.GetQuery.self)
    }
}

extension KubernetesContracts4.Apiextensions.V1.CustomResourceDefinitions.Status.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "apis/apiextensions.k8s.io/v1/customresourcedefinitions"
        \.name
        "status"
        HTTP.Query.form(KubernetesContracts4.Apiextensions.V1.CustomResourceDefinitions.Status.Request.ReplaceQuery.self)
        HTTP.Body.json(KubernetesContracts4.Apiextensions.V1.CustomResourceDefinitions.Status.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.ApiextensionsV1CustomResourceDefinition.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.ApiextensionsV1CustomResourceDefinition.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts4.Apiextensions.V1.CustomResourceDefinitions.Status.Patch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "apis/apiextensions.k8s.io/v1/customresourcedefinitions"
        \.name
        "status"
        HTTP.Query.form(KubernetesContracts4.Apiextensions.V1.CustomResourceDefinitions.Status.Request.PatchQuery.self)
        HTTP.Body.Media.Coder()
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.ApiextensionsV1CustomResourceDefinition.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.ApiextensionsV1CustomResourceDefinition.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts4.Apiextensions.V1.CustomResourceDefinitions.Status {
    public enum Request {}
}

extension KubernetesContracts4.Apiextensions.V1.CustomResourceDefinitions.Status.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var pretty: String?

        public init(pretty: String? = nil) {
            self.pretty = pretty
        }
    }
}

extension KubernetesContracts4.Apiextensions.V1.CustomResourceDefinitions.Status.Request {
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

extension KubernetesContracts4.Apiextensions.V1.CustomResourceDefinitions.Status.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var spec: Kubernetes.ApiextensionsV1CustomResourceDefinitionSpec
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        public var status: Kubernetes.ApiextensionsV1CustomResourceDefinitionStatus?

        @inline(never)
        public init(
            spec: Kubernetes.ApiextensionsV1CustomResourceDefinitionSpec,
            apiVersion: String? = nil,
            kind: String? = nil,
            metadata: Kubernetes.MetaV1ObjectMeta? = nil,
            status: Kubernetes.ApiextensionsV1CustomResourceDefinitionStatus? = nil
        ) {
            self.spec = spec
            self.apiVersion = apiVersion
            self.kind = kind
            self.metadata = metadata
            self.status = status
        }
    }
}

extension KubernetesContracts4.Apiextensions.V1.CustomResourceDefinitions.Status.Request {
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
