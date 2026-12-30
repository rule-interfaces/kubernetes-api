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

extension KubernetesContracts10.Core.V1.Nodes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Proxy: Proxy.Interface, Sendable {
        public protocol Interface {
            func get(name: String, _ query: KubernetesContracts10.Core.V1.Nodes.Proxy.Request.GetNameQuery) async throws(Kubernetes.Failure) -> [Byte]
            func post(name: String, _ query: KubernetesContracts10.Core.V1.Nodes.Proxy.Request.PostNameQuery, _ request: HTTP.Body.Media) async throws(Kubernetes.Failure) -> [Byte]
            func put(name: String, _ query: KubernetesContracts10.Core.V1.Nodes.Proxy.Request.PutNameQuery, _ request: HTTP.Body.Media) async throws(Kubernetes.Failure) -> [Byte]
            func patch(name: String, _ query: KubernetesContracts10.Core.V1.Nodes.Proxy.Request.PatchNameQuery, _ request: HTTP.Body.Media) async throws(Kubernetes.Failure) -> [Byte]
            func delete(name: String, _ query: KubernetesContracts10.Core.V1.Nodes.Proxy.Request.DeleteNameQuery) async throws(Kubernetes.Failure) -> [Byte]
            func head(name: String, _ query: KubernetesContracts10.Core.V1.Nodes.Proxy.Request.HeadNameQuery) async throws(Kubernetes.Failure)
            func options(name: String, _ query: KubernetesContracts10.Core.V1.Nodes.Proxy.Request.OptionsNameQuery) async throws(Kubernetes.Failure) -> [Byte]
            func get(name: String, path: String, _ query: KubernetesContracts10.Core.V1.Nodes.Proxy.Request.GetNamePathQuery) async throws(Kubernetes.Failure) -> [Byte]
            func post(name: String, path: String, _ query: KubernetesContracts10.Core.V1.Nodes.Proxy.Request.PostNamePathQuery, _ request: HTTP.Body.Media) async throws(Kubernetes.Failure) -> [Byte]
            func put(name: String, path: String, _ query: KubernetesContracts10.Core.V1.Nodes.Proxy.Request.PutNamePathQuery, _ request: HTTP.Body.Media) async throws(Kubernetes.Failure) -> [Byte]
            func patch(name: String, path: String, _ query: KubernetesContracts10.Core.V1.Nodes.Proxy.Request.PatchNamePathQuery, _ request: HTTP.Body.Media) async throws(Kubernetes.Failure) -> [Byte]
            func delete(name: String, path: String, _ query: KubernetesContracts10.Core.V1.Nodes.Proxy.Request.DeleteNamePathQuery) async throws(Kubernetes.Failure) -> [Byte]
            func head(name: String, path: String, _ query: KubernetesContracts10.Core.V1.Nodes.Proxy.Request.HeadNamePathQuery) async throws(Kubernetes.Failure)
            func options(name: String, path: String, _ query: KubernetesContracts10.Core.V1.Nodes.Proxy.Request.OptionsNamePathQuery) async throws(Kubernetes.Failure) -> [Byte]
        }
    }
}

extension KubernetesContracts10.Core.V1.Nodes.Proxy: HTTP.Interface {}

extension KubernetesContracts10.Core.V1.Nodes.Proxy.GetNameQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/nodes"
        \.name
        "proxy"
        HTTP.Query.form(KubernetesContracts10.Core.V1.Nodes.Proxy.Request.GetNameQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts10.Core.V1.Nodes.Proxy.PostNameQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/nodes"
        \.name
        "proxy"
        HTTP.Query.form(KubernetesContracts10.Core.V1.Nodes.Proxy.Request.PostNameQuery.self)
        HTTP.Body.Media.Coder()
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts10.Core.V1.Nodes.Proxy.PutNameQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/nodes"
        \.name
        "proxy"
        HTTP.Query.form(KubernetesContracts10.Core.V1.Nodes.Proxy.Request.PutNameQuery.self)
        HTTP.Body.Media.Coder()
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts10.Core.V1.Nodes.Proxy.PatchNameQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/nodes"
        \.name
        "proxy"
        HTTP.Query.form(KubernetesContracts10.Core.V1.Nodes.Proxy.Request.PatchNameQuery.self)
        HTTP.Body.Media.Coder()
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts10.Core.V1.Nodes.Proxy.DeleteNameQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/nodes"
        \.name
        "proxy"
        HTTP.Query.form(KubernetesContracts10.Core.V1.Nodes.Proxy.Request.DeleteNameQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts10.Core.V1.Nodes.Proxy.HeadNameQuery: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .head
        "api/v1/nodes"
        \.name
        "proxy"
        HTTP.Query.form(KubernetesContracts10.Core.V1.Nodes.Proxy.Request.HeadNameQuery.self)
    }
}

extension KubernetesContracts10.Core.V1.Nodes.Proxy.OptionsNameQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .options
        "api/v1/nodes"
        \.name
        "proxy"
        HTTP.Query.form(KubernetesContracts10.Core.V1.Nodes.Proxy.Request.OptionsNameQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts10.Core.V1.Nodes.Proxy.GetNamePath: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/nodes"
        \.name
        "proxy"
        HTTP.Segments.Reserved<String>()
        HTTP.Query.form(KubernetesContracts10.Core.V1.Nodes.Proxy.Request.GetNamePathQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts10.Core.V1.Nodes.Proxy.PostNamePath: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/nodes"
        \.name
        "proxy"
        HTTP.Segments.Reserved<String>()
        HTTP.Query.form(KubernetesContracts10.Core.V1.Nodes.Proxy.Request.PostNamePathQuery.self)
        HTTP.Body.Media.Coder()
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts10.Core.V1.Nodes.Proxy.PutNamePath: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/nodes"
        \.name
        "proxy"
        HTTP.Segments.Reserved<String>()
        HTTP.Query.form(KubernetesContracts10.Core.V1.Nodes.Proxy.Request.PutNamePathQuery.self)
        HTTP.Body.Media.Coder()
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts10.Core.V1.Nodes.Proxy.PatchNamePath: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/nodes"
        \.name
        "proxy"
        HTTP.Segments.Reserved<String>()
        HTTP.Query.form(KubernetesContracts10.Core.V1.Nodes.Proxy.Request.PatchNamePathQuery.self)
        HTTP.Body.Media.Coder()
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts10.Core.V1.Nodes.Proxy.DeleteNamePath: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/nodes"
        \.name
        "proxy"
        HTTP.Segments.Reserved<String>()
        HTTP.Query.form(KubernetesContracts10.Core.V1.Nodes.Proxy.Request.DeleteNamePathQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts10.Core.V1.Nodes.Proxy.HeadNamePath: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .head
        "api/v1/nodes"
        \.name
        "proxy"
        HTTP.Segments.Reserved<String>()
        HTTP.Query.form(KubernetesContracts10.Core.V1.Nodes.Proxy.Request.HeadNamePathQuery.self)
    }
}

extension KubernetesContracts10.Core.V1.Nodes.Proxy.OptionsNamePath: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .options
        "api/v1/nodes"
        \.name
        "proxy"
        HTTP.Segments.Reserved<String>()
        HTTP.Query.form(KubernetesContracts10.Core.V1.Nodes.Proxy.Request.OptionsNamePathQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts10.Core.V1.Nodes.Proxy {
    public enum Request {}
}

extension KubernetesContracts10.Core.V1.Nodes.Proxy.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetNameQuery: Hashable, Sendable, Form.Coded {
        public var path: String?

        public init(path: String? = nil) {
            self.path = path
        }
    }
}

extension KubernetesContracts10.Core.V1.Nodes.Proxy.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PostNameQuery: Hashable, Sendable, Form.Coded {
        public var path: String?

        public init(path: String? = nil) {
            self.path = path
        }
    }
}

extension KubernetesContracts10.Core.V1.Nodes.Proxy.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PutNameQuery: Hashable, Sendable, Form.Coded {
        public var path: String?

        public init(path: String? = nil) {
            self.path = path
        }
    }
}

extension KubernetesContracts10.Core.V1.Nodes.Proxy.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PatchNameQuery: Hashable, Sendable, Form.Coded {
        public var path: String?

        public init(path: String? = nil) {
            self.path = path
        }
    }
}

extension KubernetesContracts10.Core.V1.Nodes.Proxy.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteNameQuery: Hashable, Sendable, Form.Coded {
        public var path: String?

        public init(path: String? = nil) {
            self.path = path
        }
    }
}

extension KubernetesContracts10.Core.V1.Nodes.Proxy.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct HeadNameQuery: Hashable, Sendable, Form.Coded {
        public var path: String?

        public init(path: String? = nil) {
            self.path = path
        }
    }
}

extension KubernetesContracts10.Core.V1.Nodes.Proxy.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct OptionsNameQuery: Hashable, Sendable, Form.Coded {
        public var path: String?

        public init(path: String? = nil) {
            self.path = path
        }
    }
}

extension KubernetesContracts10.Core.V1.Nodes.Proxy.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetNamePathQuery: Hashable, Sendable, Form.Coded {
        public var path: String?

        public init(path: String? = nil) {
            self.path = path
        }
    }
}

extension KubernetesContracts10.Core.V1.Nodes.Proxy.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PostNamePathQuery: Hashable, Sendable, Form.Coded {
        public var path: String?

        public init(path: String? = nil) {
            self.path = path
        }
    }
}

extension KubernetesContracts10.Core.V1.Nodes.Proxy.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PutNamePathQuery: Hashable, Sendable, Form.Coded {
        public var path: String?

        public init(path: String? = nil) {
            self.path = path
        }
    }
}

extension KubernetesContracts10.Core.V1.Nodes.Proxy.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PatchNamePathQuery: Hashable, Sendable, Form.Coded {
        public var path: String?

        public init(path: String? = nil) {
            self.path = path
        }
    }
}

extension KubernetesContracts10.Core.V1.Nodes.Proxy.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteNamePathQuery: Hashable, Sendable, Form.Coded {
        public var path: String?

        public init(path: String? = nil) {
            self.path = path
        }
    }
}

extension KubernetesContracts10.Core.V1.Nodes.Proxy.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct HeadNamePathQuery: Hashable, Sendable, Form.Coded {
        public var path: String?

        public init(path: String? = nil) {
            self.path = path
        }
    }
}

extension KubernetesContracts10.Core.V1.Nodes.Proxy.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct OptionsNamePathQuery: Hashable, Sendable, Form.Coded {
        public var path: String?

        public init(path: String? = nil) {
            self.path = path
        }
    }
}
