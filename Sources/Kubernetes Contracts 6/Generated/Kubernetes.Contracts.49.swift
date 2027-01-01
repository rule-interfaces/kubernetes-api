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

extension KubernetesContracts6.FlowcontrolApiserver.V1.Watch {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PriorityLevelConfigurations: PriorityLevelConfigurations.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: KubernetesContracts6.FlowcontrolApiserver.V1.Watch.PriorityLevelConfigurations.Request.GetQuery
            ) async throws(Kubernetes.Failure) -> Async.Sequence.Witness<Kubernetes.MetaV1WatchEvent, Kubernetes.Failure>
            func get(
                name: String,
                _ query: KubernetesContracts6.FlowcontrolApiserver.V1.Watch.PriorityLevelConfigurations.Request.GetNameQuery
            ) async throws(Kubernetes.Failure) -> Async.Sequence.Witness<Kubernetes.MetaV1WatchEvent, Kubernetes.Failure>
        }
    }
}

extension KubernetesContracts6.FlowcontrolApiserver.V1.Watch.PriorityLevelConfigurations: HTTP.Interface {}

extension KubernetesContracts6.FlowcontrolApiserver.V1.Watch.PriorityLevelConfigurations.GetQuery: HTTP.Streaming {
    public typealias Part = Kubernetes.MetaV1WatchEvent

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/flowcontrol.apiserver.k8s.io/v1/watch/prioritylevelconfigurations"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/json"))
        HTTP.Query.form(KubernetesContracts6.FlowcontrolApiserver.V1.Watch.PriorityLevelConfigurations.Request.GetQuery.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.lines) }
}

extension KubernetesContracts6.FlowcontrolApiserver.V1.Watch.PriorityLevelConfigurations.GetName: HTTP.Streaming {
    public typealias Part = Kubernetes.MetaV1WatchEvent

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/flowcontrol.apiserver.k8s.io/v1/watch/prioritylevelconfigurations"
        \.name
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/json"))
        HTTP.Query.form(KubernetesContracts6.FlowcontrolApiserver.V1.Watch.PriorityLevelConfigurations.Request.GetNameQuery.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.lines) }
}

extension KubernetesContracts6.FlowcontrolApiserver.V1.Watch.PriorityLevelConfigurations {
    public enum Request {}
}

extension KubernetesContracts6.FlowcontrolApiserver.V1.Watch.PriorityLevelConfigurations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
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

extension KubernetesContracts6.FlowcontrolApiserver.V1.Watch.PriorityLevelConfigurations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetNameQuery: Hashable, Sendable, Form.Coded {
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
