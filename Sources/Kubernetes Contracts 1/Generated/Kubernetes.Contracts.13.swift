public import Byte
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import Kubernetes_Types

extension KubernetesContracts1.Core.V1.Namespaces.Pods {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Proxy: Proxy.Interface, Sendable {
        public protocol Interface {
            func get(namespace: String, name: String, _ query: KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.Request.GetNamespaceNameQuery) async throws(Kubernetes.Failure) -> [Byte]
            func post(
                namespace: String,
                name: String,
                _ query: KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.Request.PostNamespaceNameQuery,
                _ request: HTTP.Body.Media
            ) async throws(Kubernetes.Failure) -> [Byte]
            func put(
                namespace: String,
                name: String,
                _ query: KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.Request.PutNamespaceNameQuery,
                _ request: HTTP.Body.Media
            ) async throws(Kubernetes.Failure) -> [Byte]
            func patch(
                namespace: String,
                name: String,
                _ query: KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.Request.PatchNamespaceNameQuery,
                _ request: HTTP.Body.Media
            ) async throws(Kubernetes.Failure) -> [Byte]
            func delete(namespace: String, name: String, _ query: KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.Request.DeleteNamespaceNameQuery) async throws(Kubernetes.Failure) -> [Byte]
            func head(namespace: String, name: String, _ query: KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.Request.HeadNamespaceNameQuery) async throws(Kubernetes.Failure)
            func options(namespace: String, name: String, _ query: KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.Request.OptionsNamespaceNameQuery) async throws(Kubernetes.Failure) -> [Byte]
            func get(
                namespace: String,
                name: String,
                path: String,
                _ query: KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.Request.GetNamespaceNamePathQuery
            ) async throws(Kubernetes.Failure) -> [Byte]
            func post(
                namespace: String,
                name: String,
                path: String,
                _ query: KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.Request.PostNamespaceNamePathQuery,
                _ request: HTTP.Body.Media
            ) async throws(Kubernetes.Failure) -> [Byte]
            func put(
                namespace: String,
                name: String,
                path: String,
                _ query: KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.Request.PutNamespaceNamePathQuery,
                _ request: HTTP.Body.Media
            ) async throws(Kubernetes.Failure) -> [Byte]
            func patch(
                namespace: String,
                name: String,
                path: String,
                _ query: KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.Request.PatchNamespaceNamePathQuery,
                _ request: HTTP.Body.Media
            ) async throws(Kubernetes.Failure) -> [Byte]
            func delete(
                namespace: String,
                name: String,
                path: String,
                _ query: KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.Request.DeleteNamespaceNamePathQuery
            ) async throws(Kubernetes.Failure) -> [Byte]
            func head(namespace: String, name: String, path: String, _ query: KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.Request.HeadNamespaceNamePathQuery) async throws(Kubernetes.Failure)
            func options(
                namespace: String,
                name: String,
                path: String,
                _ query: KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.Request.OptionsNamespaceNamePathQuery
            ) async throws(Kubernetes.Failure) -> [Byte]
        }
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy: HTTP.Interface {}

extension KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.GetNamespaceNameQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/namespaces"
        \.namespace
        "pods"
        \.name
        "proxy"
        HTTP.Query.form(KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.Request.GetNamespaceNameQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.PostNamespaceNameQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/namespaces"
        \.namespace
        "pods"
        \.name
        "proxy"
        HTTP.Query.form(KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.Request.PostNamespaceNameQuery.self)
        HTTP.Body.Media.Coder()
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.PutNamespaceNameQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/namespaces"
        \.namespace
        "pods"
        \.name
        "proxy"
        HTTP.Query.form(KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.Request.PutNamespaceNameQuery.self)
        HTTP.Body.Media.Coder()
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.PatchNamespaceNameQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/namespaces"
        \.namespace
        "pods"
        \.name
        "proxy"
        HTTP.Query.form(KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.Request.PatchNamespaceNameQuery.self)
        HTTP.Body.Media.Coder()
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.DeleteNamespaceNameQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/namespaces"
        \.namespace
        "pods"
        \.name
        "proxy"
        HTTP.Query.form(KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.Request.DeleteNamespaceNameQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.HeadNamespaceNameQuery: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .head
        "api/v1/namespaces"
        \.namespace
        "pods"
        \.name
        "proxy"
        HTTP.Query.form(KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.Request.HeadNamespaceNameQuery.self)
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.OptionsNamespaceNameQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .options
        "api/v1/namespaces"
        \.namespace
        "pods"
        \.name
        "proxy"
        HTTP.Query.form(KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.Request.OptionsNamespaceNameQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.GetNamespaceNamePath: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/namespaces"
        \.namespace
        "pods"
        \.name
        "proxy"
        HTTP.Segments.Reserved<String>()
        HTTP.Query.form(KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.Request.GetNamespaceNamePathQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.PostNamespaceNamePath: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/namespaces"
        \.namespace
        "pods"
        \.name
        "proxy"
        HTTP.Segments.Reserved<String>()
        HTTP.Query.form(KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.Request.PostNamespaceNamePathQuery.self)
        HTTP.Body.Media.Coder()
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.PutNamespaceNamePath: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/namespaces"
        \.namespace
        "pods"
        \.name
        "proxy"
        HTTP.Segments.Reserved<String>()
        HTTP.Query.form(KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.Request.PutNamespaceNamePathQuery.self)
        HTTP.Body.Media.Coder()
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.PatchNamespaceNamePath: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/namespaces"
        \.namespace
        "pods"
        \.name
        "proxy"
        HTTP.Segments.Reserved<String>()
        HTTP.Query.form(KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.Request.PatchNamespaceNamePathQuery.self)
        HTTP.Body.Media.Coder()
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.DeleteNamespaceNamePath: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/namespaces"
        \.namespace
        "pods"
        \.name
        "proxy"
        HTTP.Segments.Reserved<String>()
        HTTP.Query.form(KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.Request.DeleteNamespaceNamePathQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.HeadNamespaceNamePath: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .head
        "api/v1/namespaces"
        \.namespace
        "pods"
        \.name
        "proxy"
        HTTP.Segments.Reserved<String>()
        HTTP.Query.form(KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.Request.HeadNamespaceNamePathQuery.self)
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.OptionsNamespaceNamePath: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .options
        "api/v1/namespaces"
        \.namespace
        "pods"
        \.name
        "proxy"
        HTTP.Segments.Reserved<String>()
        HTTP.Query.form(KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.Request.OptionsNamespaceNamePathQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy {
    public enum Request {}
}

extension KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetNamespaceNameQuery: Hashable, Sendable, Form.Coded {
        public var path: String?

        public init(path: String? = nil) {
            self.path = path
        }
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PostNamespaceNameQuery: Hashable, Sendable, Form.Coded {
        public var path: String?

        public init(path: String? = nil) {
            self.path = path
        }
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PutNamespaceNameQuery: Hashable, Sendable, Form.Coded {
        public var path: String?

        public init(path: String? = nil) {
            self.path = path
        }
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PatchNamespaceNameQuery: Hashable, Sendable, Form.Coded {
        public var path: String?

        public init(path: String? = nil) {
            self.path = path
        }
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteNamespaceNameQuery: Hashable, Sendable, Form.Coded {
        public var path: String?

        public init(path: String? = nil) {
            self.path = path
        }
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct HeadNamespaceNameQuery: Hashable, Sendable, Form.Coded {
        public var path: String?

        public init(path: String? = nil) {
            self.path = path
        }
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct OptionsNamespaceNameQuery: Hashable, Sendable, Form.Coded {
        public var path: String?

        public init(path: String? = nil) {
            self.path = path
        }
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetNamespaceNamePathQuery: Hashable, Sendable, Form.Coded {
        public var path: String?

        public init(path: String? = nil) {
            self.path = path
        }
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PostNamespaceNamePathQuery: Hashable, Sendable, Form.Coded {
        public var path: String?

        public init(path: String? = nil) {
            self.path = path
        }
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PutNamespaceNamePathQuery: Hashable, Sendable, Form.Coded {
        public var path: String?

        public init(path: String? = nil) {
            self.path = path
        }
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PatchNamespaceNamePathQuery: Hashable, Sendable, Form.Coded {
        public var path: String?

        public init(path: String? = nil) {
            self.path = path
        }
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteNamespaceNamePathQuery: Hashable, Sendable, Form.Coded {
        public var path: String?

        public init(path: String? = nil) {
            self.path = path
        }
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct HeadNamespaceNamePathQuery: Hashable, Sendable, Form.Coded {
        public var path: String?

        public init(path: String? = nil) {
            self.path = path
        }
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Pods.Proxy.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct OptionsNamespaceNamePathQuery: Hashable, Sendable, Form.Coded {
        public var path: String?

        public init(path: String? = nil) {
            self.path = path
        }
    }
}
