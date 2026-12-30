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

extension KubernetesContracts2.Core.V1.Namespaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Finalize: Finalize.Interface, Sendable {
        public protocol Interface {
            func replace(
                namespace: String,
                _ query: KubernetesContracts2.Core.V1.Namespaces.Finalize.Request.ReplaceQuery,
                _ request: KubernetesContracts2.Core.V1.Namespaces.Finalize.Request.Replace
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CoreV1Namespace>
        }
    }
}

extension KubernetesContracts2.Core.V1.Namespaces.Finalize: HTTP.Interface {}

extension KubernetesContracts2.Core.V1.Namespaces.Finalize.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/namespaces"
        \.namespace
        "finalize"
        HTTP.Query.form(KubernetesContracts2.Core.V1.Namespaces.Finalize.Request.ReplaceQuery.self)
        HTTP.Body.json(KubernetesContracts2.Core.V1.Namespaces.Finalize.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.CoreV1Namespace.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.CoreV1Namespace.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts2.Core.V1.Namespaces.Finalize {
    public enum Request {}
}

extension KubernetesContracts2.Core.V1.Namespaces.Finalize.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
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

extension KubernetesContracts2.Core.V1.Namespaces.Finalize.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        public var spec: Kubernetes.CoreV1NamespaceSpec?
        public var status: Kubernetes.CoreV1NamespaceStatus?

        public init(
            apiVersion: String? = nil,
            kind: String? = nil,
            metadata: Kubernetes.MetaV1ObjectMeta? = nil,
            spec: Kubernetes.CoreV1NamespaceSpec? = nil,
            status: Kubernetes.CoreV1NamespaceStatus? = nil
        ) {
            self.apiVersion = apiVersion
            self.kind = kind
            self.metadata = metadata
            self.spec = spec
            self.status = status
        }
    }
}
