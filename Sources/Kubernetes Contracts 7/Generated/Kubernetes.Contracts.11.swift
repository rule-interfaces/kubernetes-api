public import Async_Sequence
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
public import Kubernetes_Types_1

extension KubernetesContracts7.Lifecycle.V1alpha1.Watch.Namespaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Evictions: Evictions.Interface, Sendable {
        public protocol Interface {
            func get(
                namespace: String,
                _ query: KubernetesContracts7.Lifecycle.V1alpha1.Watch.Namespaces.Evictions.Request.GetNamespaceQuery
            ) async throws(Kubernetes.Failure) -> Async.Sequence.Witness<Kubernetes.MetaV1WatchEvent, Kubernetes.Failure>
            func get(
                namespace: String,
                name: String,
                _ query: KubernetesContracts7.Lifecycle.V1alpha1.Watch.Namespaces.Evictions.Request.GetNamespaceNameQuery
            ) async throws(Kubernetes.Failure) -> Async.Sequence.Witness<Kubernetes.MetaV1WatchEvent, Kubernetes.Failure>
        }
    }
}

extension KubernetesContracts7.Lifecycle.V1alpha1.Watch.Namespaces.Evictions: HTTP.Interface {}

extension KubernetesContracts7.Lifecycle.V1alpha1.Watch.Namespaces.Evictions.GetNamespaceQuery: HTTP.Streaming {
    public typealias Part = Kubernetes.MetaV1WatchEvent

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/lifecycle.k8s.io/v1alpha1/watch/namespaces"
        \.namespace
        "evictions"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/json"))
        HTTP.Query.form(KubernetesContracts7.Lifecycle.V1alpha1.Watch.Namespaces.Evictions.Request.GetNamespaceQuery.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.lines) }
}

extension KubernetesContracts7.Lifecycle.V1alpha1.Watch.Namespaces.Evictions.GetNamespaceName: HTTP.Streaming {
    public typealias Part = Kubernetes.MetaV1WatchEvent

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/lifecycle.k8s.io/v1alpha1/watch/namespaces"
        \.namespace
        "evictions"
        \.name
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/json"))
        HTTP.Query.form(KubernetesContracts7.Lifecycle.V1alpha1.Watch.Namespaces.Evictions.Request.GetNamespaceNameQuery.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.lines) }
}

extension KubernetesContracts7.Lifecycle.V1alpha1.Watch.Namespaces.Evictions {
    public enum Request {}
}

extension KubernetesContracts7.Lifecycle.V1alpha1.Watch.Namespaces.Evictions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetNamespaceQuery: Hashable, Sendable, Form.Coded {
        @Named("allowWatchBookmarks")
        public var allowWatchBookmarks: Bool?
        public var `continue`: String?
        @Named("fieldSelector")
        public var fieldSelector: String?
        @Named("labelSelector")
        public var labelSelector: String?
        public var limit: Int64?
        public var pretty: String?
        @Named("resourceVersion")
        public var resourceVersion: String?
        @Named("resourceVersionMatch")
        public var resourceVersionMatch: String?
        @Named("sendInitialEvents")
        public var sendInitialEvents: Bool?
        @Named("shardSelector")
        public var shardSelector: String?
        @Named("timeoutSeconds")
        public var timeoutSeconds: Int64?
        public var watch: Bool?

        public init(
            allowWatchBookmarks: Bool? = nil,
            continue: String? = nil,
            fieldSelector: String? = nil,
            labelSelector: String? = nil,
            limit: Int64? = nil,
            pretty: String? = nil,
            resourceVersion: String? = nil,
            resourceVersionMatch: String? = nil,
            sendInitialEvents: Bool? = nil,
            shardSelector: String? = nil,
            timeoutSeconds: Int64? = nil,
            watch: Bool? = nil
        ) {
            self.allowWatchBookmarks = allowWatchBookmarks
            self.`continue` = `continue`
            self.fieldSelector = fieldSelector
            self.labelSelector = labelSelector
            self.limit = limit
            self.pretty = pretty
            self.resourceVersion = resourceVersion
            self.resourceVersionMatch = resourceVersionMatch
            self.sendInitialEvents = sendInitialEvents
            self.shardSelector = shardSelector
            self.timeoutSeconds = timeoutSeconds
            self.watch = watch
        }
    }
}

extension KubernetesContracts7.Lifecycle.V1alpha1.Watch.Namespaces.Evictions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetNamespaceNameQuery: Hashable, Sendable, Form.Coded {
        @Named("allowWatchBookmarks")
        public var allowWatchBookmarks: Bool?
        public var `continue`: String?
        @Named("fieldSelector")
        public var fieldSelector: String?
        @Named("labelSelector")
        public var labelSelector: String?
        public var limit: Int64?
        public var pretty: String?
        @Named("resourceVersion")
        public var resourceVersion: String?
        @Named("resourceVersionMatch")
        public var resourceVersionMatch: String?
        @Named("sendInitialEvents")
        public var sendInitialEvents: Bool?
        @Named("shardSelector")
        public var shardSelector: String?
        @Named("timeoutSeconds")
        public var timeoutSeconds: Int64?
        public var watch: Bool?

        public init(
            allowWatchBookmarks: Bool? = nil,
            continue: String? = nil,
            fieldSelector: String? = nil,
            labelSelector: String? = nil,
            limit: Int64? = nil,
            pretty: String? = nil,
            resourceVersion: String? = nil,
            resourceVersionMatch: String? = nil,
            sendInitialEvents: Bool? = nil,
            shardSelector: String? = nil,
            timeoutSeconds: Int64? = nil,
            watch: Bool? = nil
        ) {
            self.allowWatchBookmarks = allowWatchBookmarks
            self.`continue` = `continue`
            self.fieldSelector = fieldSelector
            self.labelSelector = labelSelector
            self.limit = limit
            self.pretty = pretty
            self.resourceVersion = resourceVersion
            self.resourceVersionMatch = resourceVersionMatch
            self.sendInitialEvents = sendInitialEvents
            self.shardSelector = shardSelector
            self.timeoutSeconds = timeoutSeconds
            self.watch = watch
        }
    }
}
