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

extension KubernetesContracts7.Networking.V1.ServiceCidrs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func get(name: String, _ query: KubernetesContracts7.Networking.V1.ServiceCidrs.Status.Request.GetQuery) async throws(Kubernetes.Failure) -> Kubernetes.NetworkingV1ServiceCIDR
            func replace(
                name: String,
                _ query: KubernetesContracts7.Networking.V1.ServiceCidrs.Status.Request.ReplaceQuery,
                _ request: KubernetesContracts7.Networking.V1.ServiceCidrs.Status.Request.Replace
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.NetworkingV1ServiceCIDR>
            func patch(
                name: String,
                _ query: KubernetesContracts7.Networking.V1.ServiceCidrs.Status.Request.PatchQuery,
                _ request: HTTP.Body.Media
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.NetworkingV1ServiceCIDR>
        }
    }
}

extension KubernetesContracts7.Networking.V1.ServiceCidrs.Status: HTTP.Interface {}

extension KubernetesContracts7.Networking.V1.ServiceCidrs.Status.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/networking.k8s.io/v1/servicecidrs"
        \.name
        "status"
        HTTP.Query.form(KubernetesContracts7.Networking.V1.ServiceCidrs.Status.Request.GetQuery.self)
    }
}

extension KubernetesContracts7.Networking.V1.ServiceCidrs.Status.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "apis/networking.k8s.io/v1/servicecidrs"
        \.name
        "status"
        HTTP.Query.form(KubernetesContracts7.Networking.V1.ServiceCidrs.Status.Request.ReplaceQuery.self)
        HTTP.Body.json(KubernetesContracts7.Networking.V1.ServiceCidrs.Status.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.NetworkingV1ServiceCIDR.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.NetworkingV1ServiceCIDR.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts7.Networking.V1.ServiceCidrs.Status.Patch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "apis/networking.k8s.io/v1/servicecidrs"
        \.name
        "status"
        HTTP.Query.form(KubernetesContracts7.Networking.V1.ServiceCidrs.Status.Request.PatchQuery.self)
        HTTP.Body.Media.Coder()
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.NetworkingV1ServiceCIDR.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.NetworkingV1ServiceCIDR.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts7.Networking.V1.ServiceCidrs.Status {
    public enum Request {}
}

extension KubernetesContracts7.Networking.V1.ServiceCidrs.Status.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var pretty: String?

        public init(pretty: String? = nil) {
            self.pretty = pretty
        }
    }
}

extension KubernetesContracts7.Networking.V1.ServiceCidrs.Status.Request {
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

extension KubernetesContracts7.Networking.V1.ServiceCidrs.Status.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        public var spec: Kubernetes.NetworkingV1ServiceCIDRSpec?
        public var status: Kubernetes.NetworkingV1ServiceCIDRStatus?

        public init(
            apiVersion: String? = nil,
            kind: String? = nil,
            metadata: Kubernetes.MetaV1ObjectMeta? = nil,
            spec: Kubernetes.NetworkingV1ServiceCIDRSpec? = nil,
            status: Kubernetes.NetworkingV1ServiceCIDRStatus? = nil
        ) {
            self.apiVersion = apiVersion
            self.kind = kind
            self.metadata = metadata
            self.spec = spec
            self.status = status
        }
    }
}

extension KubernetesContracts7.Networking.V1.ServiceCidrs.Status.Request {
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
