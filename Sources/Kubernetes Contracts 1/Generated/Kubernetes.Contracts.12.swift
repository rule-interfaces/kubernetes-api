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
    public struct PortForward: PortForward.Interface, Sendable {
        public protocol Interface {
            func get(namespace: String, name: String, _ query: KubernetesContracts1.Core.V1.Namespaces.Pods.PortForward.Request.GetQuery) async throws(Kubernetes.Failure) -> [Byte]
            func post(namespace: String, name: String, _ query: KubernetesContracts1.Core.V1.Namespaces.Pods.PortForward.Request.PostQuery) async throws(Kubernetes.Failure) -> [Byte]
        }
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Pods.PortForward: HTTP.Interface {}

extension KubernetesContracts1.Core.V1.Namespaces.Pods.PortForward.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/namespaces"
        \.namespace
        "pods"
        \.name
        "portforward"
        HTTP.Query.form(KubernetesContracts1.Core.V1.Namespaces.Pods.PortForward.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Pods.PortForward.Post: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/namespaces"
        \.namespace
        "pods"
        \.name
        "portforward"
        HTTP.Query.form(KubernetesContracts1.Core.V1.Namespaces.Pods.PortForward.Request.PostQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Pods.PortForward {
    public enum Request {}
}

extension KubernetesContracts1.Core.V1.Namespaces.Pods.PortForward.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var ports: [Int32]?

        public init(ports: [Int32]? = nil) {
            self.ports = ports
        }
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Pods.PortForward.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PostQuery: Hashable, Sendable, Form.Coded {
        public var ports: [Int32]?

        public init(ports: [Int32]? = nil) {
            self.ports = ports
        }
    }
}
