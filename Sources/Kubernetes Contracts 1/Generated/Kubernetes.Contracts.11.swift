public import Async_Sequence
public import Byte
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
public import HTTP_Router_Stream
import IETF_RFC_9110
public import Interface
public import Kubernetes_Types

extension KubernetesContracts1.Core.V1.Namespaces.Pods {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Log: Log.Interface, Sendable {
        public protocol Interface {
            func get(
                namespace: String,
                name: String,
                _ query: KubernetesContracts1.Core.V1.Namespaces.Pods.Log.Request.GetQuery
            ) async throws(Kubernetes.Failure) -> Async.Sequence.Witness<[Byte], Kubernetes.Failure>
        }
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Pods.Log: HTTP.Interface {}

extension KubernetesContracts1.Core.V1.Namespaces.Pods.Log.Get: HTTP.Streaming {
    public typealias Part = [Byte]

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/namespaces"
        \.namespace
        "pods"
        \.name
        "log"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "text/plain"))
        HTTP.Query.form(KubernetesContracts1.Core.V1.Namespaces.Pods.Log.Request.GetQuery.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.bytes(type: "text", subtype: "plain")) }

    public static var parts: HTTP.Reply.Stream.Parts<Part> { .bytes }
}

extension KubernetesContracts1.Core.V1.Namespaces.Pods.Log {
    public enum Request {}
}

extension KubernetesContracts1.Core.V1.Namespaces.Pods.Log.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var container: String?
        public var follow: Bool?
        @Named("insecureSkipTLSVerifyBackend")
        public var insecureSkipTlsVerifyBackend: Bool?
        @Named("limitBytes")
        public var limitBytes: Int64?
        public var pretty: String?
        public var previous: Bool?
        @Named("sinceSeconds")
        public var sinceSeconds: Int64?
        public var stream: String?
        @Named("tailLines")
        public var tailLines: Int64?
        public var timestamps: Bool?

        public init(
            container: String? = nil,
            follow: Bool? = nil,
            insecureSkipTlsVerifyBackend: Bool? = nil,
            limitBytes: Int64? = nil,
            pretty: String? = nil,
            previous: Bool? = nil,
            sinceSeconds: Int64? = nil,
            stream: String? = nil,
            tailLines: Int64? = nil,
            timestamps: Bool? = nil
        ) {
            self.container = container
            self.follow = follow
            self.insecureSkipTlsVerifyBackend = insecureSkipTlsVerifyBackend
            self.limitBytes = limitBytes
            self.pretty = pretty
            self.previous = previous
            self.sinceSeconds = sinceSeconds
            self.stream = stream
            self.tailLines = tailLines
            self.timestamps = timestamps
        }
    }
}
