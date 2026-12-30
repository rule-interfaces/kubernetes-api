public import Byte
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import Kubernetes_Types

extension KubernetesContracts1.Core.V1.Namespaces.Pods {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Exec: Exec.Interface, Sendable {
        public protocol Interface {
            func get(namespace: String, name: String, _ query: KubernetesContracts1.Core.V1.Namespaces.Pods.Exec.Request.GetQuery) async throws(Kubernetes.Failure) -> [Byte]
            func post(namespace: String, name: String, _ query: KubernetesContracts1.Core.V1.Namespaces.Pods.Exec.Request.PostQuery) async throws(Kubernetes.Failure) -> [Byte]
        }
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Pods.Exec: HTTP.Interface {}

extension KubernetesContracts1.Core.V1.Namespaces.Pods.Exec.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/namespaces"
        \.namespace
        "pods"
        \.name
        "exec"
        HTTP.Query.form(KubernetesContracts1.Core.V1.Namespaces.Pods.Exec.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Pods.Exec.Post: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/namespaces"
        \.namespace
        "pods"
        \.name
        "exec"
        HTTP.Query.form(KubernetesContracts1.Core.V1.Namespaces.Pods.Exec.Request.PostQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Pods.Exec {
    public enum Request {}
}

extension KubernetesContracts1.Core.V1.Namespaces.Pods.Exec.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var command: [String]?
        public var container: String?
        public var stderr: Bool?
        public var stdin: Bool?
        public var stdout: Bool?
        public var tty: Bool?

        public init(command: [String]? = nil, container: String? = nil, stderr: Bool? = nil, stdin: Bool? = nil, stdout: Bool? = nil, tty: Bool? = nil) {
            self.command = command
            self.container = container
            self.stderr = stderr
            self.stdin = stdin
            self.stdout = stdout
            self.tty = tty
        }
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Pods.Exec.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PostQuery: Hashable, Sendable, Form.Coded {
        public var command: [String]?
        public var container: String?
        public var stderr: Bool?
        public var stdin: Bool?
        public var stdout: Bool?
        public var tty: Bool?

        public init(command: [String]? = nil, container: String? = nil, stderr: Bool? = nil, stdin: Bool? = nil, stdout: Bool? = nil, tty: Bool? = nil) {
            self.command = command
            self.container = container
            self.stderr = stderr
            self.stdin = stdin
            self.stdout = stdout
            self.tty = tty
        }
    }
}
