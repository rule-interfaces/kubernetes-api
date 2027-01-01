public import Async_Sequence
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import HTTP_Router_Stream
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Kubernetes_Types
public import Kubernetes_Types_1

extension KubernetesContracts6.FlowcontrolApiserver.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PriorityLevelConfigurations: PriorityLevelConfigurations.Interface, Sendable {
        public protocol Interface {
            var status: KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Status { get }
            func watch(
                _ query: KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Request.ListQuery
            ) async throws(Kubernetes.Failure) -> Async.Sequence.Witness<Kubernetes.MetaV1WatchEvent, Kubernetes.Failure>
            func list(
                _ query: KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Request.ListQuery
            ) async throws(Kubernetes.Failure) -> Kubernetes.FlowcontrolV1PriorityLevelConfigurationList
            func create(
                _ query: KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Request.CreateQuery,
                _ request: KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Request.Create
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.FlowcontrolV1PriorityLevelConfiguration>
            func deleteCollection(
                _ query: KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Request.DeleteCollectionQuery,
                _ request: KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Request.DeleteCollection
            ) async throws(Kubernetes.Failure) -> Kubernetes.FlowcontrolV1PriorityLevelConfigurationList
            func get(
                name: String,
                _ query: KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Request.GetQuery
            ) async throws(Kubernetes.Failure) -> Kubernetes.FlowcontrolV1PriorityLevelConfiguration
            func replace(
                name: String,
                _ query: KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Request.ReplaceQuery,
                _ request: KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Request.Replace
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.FlowcontrolV1PriorityLevelConfiguration>
            func patch(
                name: String,
                _ query: KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Request.PatchQuery,
                _ request: HTTP.Body.Media
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.FlowcontrolV1PriorityLevelConfiguration>
            func delete(
                name: String,
                _ query: KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Request.DeleteQuery,
                _ request: KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Request.Delete
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.FlowcontrolV1PriorityLevelConfigurationDeletion>
        }
    }
}

extension KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations: HTTP.Interface {}

extension KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/flowcontrol.apiserver.k8s.io/v1/prioritylevelconfigurations"
        HTTP.Query.form(KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Request.ListQuery.self)
    }
}

extension KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Watch: HTTP.Streaming {
    public typealias Part = Kubernetes.MetaV1WatchEvent

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/flowcontrol.apiserver.k8s.io/v1/prioritylevelconfigurations"
        HTTP.Query.Pair("watch", "true")
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/json"))
        HTTP.Query.form(KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Request.ListQuery.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.lines) }
}

extension KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "apis/flowcontrol.apiserver.k8s.io/v1/prioritylevelconfigurations"
        HTTP.Query.form(KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Request.CreateQuery.self)
        HTTP.Body.json(KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.FlowcontrolV1PriorityLevelConfiguration.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.FlowcontrolV1PriorityLevelConfiguration.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.DeleteCollection: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "apis/flowcontrol.apiserver.k8s.io/v1/prioritylevelconfigurations"
        HTTP.Query.form(KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Request.DeleteCollectionQuery.self)
        HTTP.Body.json(KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Request.DeleteCollection.self)
    }
}

extension KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/flowcontrol.apiserver.k8s.io/v1/prioritylevelconfigurations"
        \.name
        HTTP.Query.form(KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Request.GetQuery.self)
    }
}

extension KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "apis/flowcontrol.apiserver.k8s.io/v1/prioritylevelconfigurations"
        \.name
        HTTP.Query.form(KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Request.ReplaceQuery.self)
        HTTP.Body.json(KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.FlowcontrolV1PriorityLevelConfiguration.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.FlowcontrolV1PriorityLevelConfiguration.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Patch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "apis/flowcontrol.apiserver.k8s.io/v1/prioritylevelconfigurations"
        \.name
        HTTP.Query.form(KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Request.PatchQuery.self)
        HTTP.Body.Media.Coder()
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.FlowcontrolV1PriorityLevelConfiguration.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.FlowcontrolV1PriorityLevelConfiguration.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "apis/flowcontrol.apiserver.k8s.io/v1/prioritylevelconfigurations"
        \.name
        HTTP.Query.form(KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Request.DeleteQuery.self)
        HTTP.Body.json(KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Request.Delete.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.FlowcontrolV1PriorityLevelConfigurationDeletion.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.FlowcontrolV1PriorityLevelConfigurationDeletion.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations {
    public enum Request {}
}

extension KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pretty: String?
        @Named("allowWatchBookmarks")
        public var allowWatchBookmarks: Bool?
        public var `continue`: String?
        @Named("fieldSelector")
        public var fieldSelector: String?
        @Named("labelSelector")
        public var labelSelector: String?
        public var limit: Int64?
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

        public init(
            pretty: String? = nil,
            allowWatchBookmarks: Bool? = nil,
            continue: String? = nil,
            fieldSelector: String? = nil,
            labelSelector: String? = nil,
            limit: Int64? = nil,
            resourceVersion: String? = nil,
            resourceVersionMatch: String? = nil,
            sendInitialEvents: Bool? = nil,
            shardSelector: String? = nil,
            timeoutSeconds: Int64? = nil
        ) {
            self.pretty = pretty
            self.allowWatchBookmarks = allowWatchBookmarks
            self.`continue` = `continue`
            self.fieldSelector = fieldSelector
            self.labelSelector = labelSelector
            self.limit = limit
            self.resourceVersion = resourceVersion
            self.resourceVersionMatch = resourceVersionMatch
            self.sendInitialEvents = sendInitialEvents
            self.shardSelector = shardSelector
            self.timeoutSeconds = timeoutSeconds
        }
    }
}

extension KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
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

extension KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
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

extension KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteCollectionQuery: Hashable, Sendable, Form.Coded {
        public var pretty: String?
        public var `continue`: String?
        @Named("fieldSelector")
        public var fieldSelector: String?
        @Named("labelSelector")
        public var labelSelector: String?
        public var limit: Int64?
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

        public init(
            pretty: String? = nil,
            continue: String? = nil,
            fieldSelector: String? = nil,
            labelSelector: String? = nil,
            limit: Int64? = nil,
            resourceVersion: String? = nil,
            resourceVersionMatch: String? = nil,
            sendInitialEvents: Bool? = nil,
            shardSelector: String? = nil,
            timeoutSeconds: Int64? = nil
        ) {
            self.pretty = pretty
            self.`continue` = `continue`
            self.fieldSelector = fieldSelector
            self.labelSelector = labelSelector
            self.limit = limit
            self.resourceVersion = resourceVersion
            self.resourceVersionMatch = resourceVersionMatch
            self.sendInitialEvents = sendInitialEvents
            self.shardSelector = shardSelector
            self.timeoutSeconds = timeoutSeconds
        }
    }
}

extension KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteCollection: Hashable, Sendable, JSON.Coded {
        @Named("apiVersion")
        public var apiVersion: String?
        @Named("dryRun")
        public var dryRun: [String]?
        @Named("gracePeriodSeconds")
        public var gracePeriodSeconds: Int64?
        @Named("ignoreStoreReadErrorWithClusterBreakingPotential")
        public var ignoreStoreReadErrorWithClusterBreakingPotential: Bool?
        public var kind: String?
        @Named("orphanDependents")
        public var orphanDependents: Bool?
        public var preconditions: Kubernetes.MetaV1Preconditions?
        @Named("propagationPolicy")
        public var propagationPolicy: String?

        public init(
            apiVersion: String? = nil,
            dryRun: [String]? = nil,
            gracePeriodSeconds: Int64? = nil,
            ignoreStoreReadErrorWithClusterBreakingPotential: Bool? = nil,
            kind: String? = nil,
            orphanDependents: Bool? = nil,
            preconditions: Kubernetes.MetaV1Preconditions? = nil,
            propagationPolicy: String? = nil
        ) {
            self.apiVersion = apiVersion
            self.dryRun = dryRun
            self.gracePeriodSeconds = gracePeriodSeconds
            self.ignoreStoreReadErrorWithClusterBreakingPotential = ignoreStoreReadErrorWithClusterBreakingPotential
            self.kind = kind
            self.orphanDependents = orphanDependents
            self.preconditions = preconditions
            self.propagationPolicy = propagationPolicy
        }
    }
}

extension KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var pretty: String?

        public init(pretty: String? = nil) {
            self.pretty = pretty
        }
    }
}

extension KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Request {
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

extension KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Request {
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

extension KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Request {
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

extension KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var pretty: String?

        public init(pretty: String? = nil) {
            self.pretty = pretty
        }
    }
}

extension KubernetesContracts6.FlowcontrolApiserver.V1.PriorityLevelConfigurations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("apiVersion")
        public var apiVersion: String?
        @Named("dryRun")
        public var dryRun: [String]?
        @Named("gracePeriodSeconds")
        public var gracePeriodSeconds: Int64?
        @Named("ignoreStoreReadErrorWithClusterBreakingPotential")
        public var ignoreStoreReadErrorWithClusterBreakingPotential: Bool?
        public var kind: String?
        @Named("orphanDependents")
        public var orphanDependents: Bool?
        public var preconditions: Kubernetes.MetaV1Preconditions?
        @Named("propagationPolicy")
        public var propagationPolicy: String?

        public init(
            apiVersion: String? = nil,
            dryRun: [String]? = nil,
            gracePeriodSeconds: Int64? = nil,
            ignoreStoreReadErrorWithClusterBreakingPotential: Bool? = nil,
            kind: String? = nil,
            orphanDependents: Bool? = nil,
            preconditions: Kubernetes.MetaV1Preconditions? = nil,
            propagationPolicy: String? = nil
        ) {
            self.apiVersion = apiVersion
            self.dryRun = dryRun
            self.gracePeriodSeconds = gracePeriodSeconds
            self.ignoreStoreReadErrorWithClusterBreakingPotential = ignoreStoreReadErrorWithClusterBreakingPotential
            self.kind = kind
            self.orphanDependents = orphanDependents
            self.preconditions = preconditions
            self.propagationPolicy = propagationPolicy
        }
    }
}
