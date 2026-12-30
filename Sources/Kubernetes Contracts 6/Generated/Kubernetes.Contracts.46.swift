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

extension KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func get(
                name: String,
                _ query: KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Status.Request.GetQuery
            ) async throws(Kubernetes.Failure) -> Kubernetes.FlowcontrolV1PriorityLevelConfiguration
            func replace(
                name: String,
                _ query: KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Status.Request.ReplaceQuery,
                _ request: KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Status.Request.Replace
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.FlowcontrolV1PriorityLevelConfiguration>
            func patch(
                name: String,
                _ query: KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Status.Request.PatchQuery,
                _ request: HTTP.Body.Media
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.FlowcontrolV1PriorityLevelConfiguration>
        }
    }
}

extension KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Status: HTTP.Interface {}

extension KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Status.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/flowcontrol.apiserver.k8s.io/v1/prioritylevelconfigurations"
        \.name
        "status"
        HTTP.Query.form(KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Status.Request.GetQuery.self)
    }
}

extension KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Status.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "apis/flowcontrol.apiserver.k8s.io/v1/prioritylevelconfigurations"
        \.name
        "status"
        HTTP.Query.form(KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Status.Request.ReplaceQuery.self)
        HTTP.Body.json(KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Status.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.FlowcontrolV1PriorityLevelConfiguration.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.FlowcontrolV1PriorityLevelConfiguration.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Status.Patch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "apis/flowcontrol.apiserver.k8s.io/v1/prioritylevelconfigurations"
        \.name
        "status"
        HTTP.Query.form(KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Status.Request.PatchQuery.self)
        HTTP.Body.Media.Coder()
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.FlowcontrolV1PriorityLevelConfiguration.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.FlowcontrolV1PriorityLevelConfiguration.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Status {
    public enum Request {}
}

extension KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Status.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var pretty: String?

        public init(pretty: String? = nil) {
            self.pretty = pretty
        }
    }
}

extension KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Status.Request {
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

extension KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Status.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var spec: Kubernetes.FlowcontrolV1PriorityLevelConfigurationSpec
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        public var status: Kubernetes.FlowcontrolV1PriorityLevelConfigurationStatus?

        public init(
            spec: Kubernetes.FlowcontrolV1PriorityLevelConfigurationSpec,
            apiVersion: String? = nil,
            kind: String? = nil,
            metadata: Kubernetes.MetaV1ObjectMeta? = nil,
            status: Kubernetes.FlowcontrolV1PriorityLevelConfigurationStatus? = nil
        ) {
            self.spec = spec
            self.apiVersion = apiVersion
            self.kind = kind
            self.metadata = metadata
            self.status = status
        }
    }
}

extension KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Status.Request {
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
