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

extension KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func get(
                namespace: String,
                name: String,
                _ query: KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.Status.Request.GetQuery
            ) async throws(Kubernetes.Failure) -> Kubernetes.AutoscalingV2HorizontalPodAutoscaler
            func replace(
                namespace: String,
                name: String,
                _ query: KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.Status.Request.ReplaceQuery,
                _ request: KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.Status.Request.Replace
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.AutoscalingV2HorizontalPodAutoscaler>
            func patch(
                namespace: String,
                name: String,
                _ query: KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.Status.Request.PatchQuery,
                _ request: HTTP.Body.Media
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.AutoscalingV2HorizontalPodAutoscaler>
        }
    }
}

extension KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.Status: HTTP.Interface {}

extension KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.Status.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/autoscaling/v2/namespaces"
        \.namespace
        "horizontalpodautoscalers"
        \.name
        "status"
        HTTP.Query.form(KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.Status.Request.GetQuery.self)
    }
}

extension KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.Status.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "apis/autoscaling/v2/namespaces"
        \.namespace
        "horizontalpodautoscalers"
        \.name
        "status"
        HTTP.Query.form(KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.Status.Request.ReplaceQuery.self)
        HTTP.Body.json(KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.Status.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.AutoscalingV2HorizontalPodAutoscaler.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.AutoscalingV2HorizontalPodAutoscaler.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.Status.Patch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "apis/autoscaling/v2/namespaces"
        \.namespace
        "horizontalpodautoscalers"
        \.name
        "status"
        HTTP.Query.form(KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.Status.Request.PatchQuery.self)
        HTTP.Body.Media.Coder()
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.AutoscalingV2HorizontalPodAutoscaler.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.AutoscalingV2HorizontalPodAutoscaler.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.Status {
    public enum Request {}
}

extension KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.Status.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var pretty: String?

        public init(pretty: String? = nil) {
            self.pretty = pretty
        }
    }
}

extension KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.Status.Request {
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

extension KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.Status.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var spec: Kubernetes.AutoscalingV2HorizontalPodAutoscalerSpec
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        public var status: Kubernetes.AutoscalingV2HorizontalPodAutoscalerStatus?

        public init(
            spec: Kubernetes.AutoscalingV2HorizontalPodAutoscalerSpec,
            apiVersion: String? = nil,
            kind: String? = nil,
            metadata: Kubernetes.MetaV1ObjectMeta? = nil,
            status: Kubernetes.AutoscalingV2HorizontalPodAutoscalerStatus? = nil
        ) {
            self.spec = spec
            self.apiVersion = apiVersion
            self.kind = kind
            self.metadata = metadata
            self.status = status
        }
    }
}

extension KubernetesContracts5.Autoscaling.V2.Namespaces.HorizontalPodAutoscalers.Status.Request {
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
