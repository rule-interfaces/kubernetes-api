public import Async_Sequence
import Coder_Macros
public import Form
import Form_IETF_RFC_4648
public import Form_Macros
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import HTTP_Router_Stream
public import IETF_RFC_4648
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros
public import Kubernetes_Types
public import Kubernetes_Types_1

extension KubernetesContracts1.Core.V1.Namespaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ConfigMaps: ConfigMaps.Interface, Sendable {
        public protocol Interface {
            func watch(
                namespace: String,
                _ query: KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Request.ListQuery
            ) async throws(Kubernetes.Failure) -> Async.Sequence.Witness<Kubernetes.MetaV1WatchEvent, Kubernetes.Failure>
            func list(namespace: String, _ query: KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Request.ListQuery) async throws(Kubernetes.Failure) -> Kubernetes.CoreV1ConfigMapList
            func create(
                namespace: String,
                _ query: KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Request.CreateQuery,
                _ request: KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Request.Create
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CoreV1ConfigMap>
            func deleteCollection(
                namespace: String,
                _ query: KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Request.DeleteCollectionQuery,
                _ request: KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Request.DeleteCollection
            ) async throws(Kubernetes.Failure) -> Kubernetes.CoreV1ConfigMapList
            func get(namespace: String, name: String, _ query: KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Request.GetQuery) async throws(Kubernetes.Failure) -> Kubernetes.CoreV1ConfigMap
            func replace(
                namespace: String,
                name: String,
                _ query: KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Request.ReplaceQuery,
                _ request: KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Request.Replace
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CoreV1ConfigMap>
            func patch(
                namespace: String,
                name: String,
                _ query: KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Request.PatchQuery,
                _ request: HTTP.Body.Media
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CoreV1ConfigMap>
            func delete(
                namespace: String,
                name: String,
                _ query: KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Request.DeleteQuery,
                _ request: KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Request.Delete
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CoreV1ConfigMapDeletion>
        }
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.ConfigMaps: HTTP.Interface {}

extension KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/namespaces"
        \.namespace
        "configmaps"
        HTTP.Query.form(KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Request.ListQuery.self)
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Watch: HTTP.Streaming {
    public typealias Part = Kubernetes.MetaV1WatchEvent

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/namespaces"
        \.namespace
        "configmaps"
        HTTP.Query.Pair("watch", "true")
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/json"))
        HTTP.Query.form(KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Request.ListQuery.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.lines) }
}

extension KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/namespaces"
        \.namespace
        "configmaps"
        HTTP.Query.form(KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Request.CreateQuery.self)
        HTTP.Body.json(KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.CoreV1ConfigMap.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.CoreV1ConfigMap.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.DeleteCollection: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/namespaces"
        \.namespace
        "configmaps"
        HTTP.Query.form(KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Request.DeleteCollectionQuery.self)
        HTTP.Body.json(KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Request.DeleteCollection.self)
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/namespaces"
        \.namespace
        "configmaps"
        \.name
        HTTP.Query.form(KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Request.GetQuery.self)
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/namespaces"
        \.namespace
        "configmaps"
        \.name
        HTTP.Query.form(KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Request.ReplaceQuery.self)
        HTTP.Body.json(KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.CoreV1ConfigMap.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.CoreV1ConfigMap.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Patch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/namespaces"
        \.namespace
        "configmaps"
        \.name
        HTTP.Query.form(KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Request.PatchQuery.self)
        HTTP.Body.Media.Coder()
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.CoreV1ConfigMap.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.CoreV1ConfigMap.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/namespaces"
        \.namespace
        "configmaps"
        \.name
        HTTP.Query.form(KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Request.DeleteQuery.self)
        HTTP.Body.json(KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Request.Delete.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.CoreV1ConfigMapDeletion.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.CoreV1ConfigMapDeletion.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.ConfigMaps {
    public enum Request {}
}

extension KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Request {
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

extension KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Request {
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

extension KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("apiVersion")
        public var apiVersion: String?
        @Named("binaryData")
        public var binaryData: [String: IETF.RFC.`4648`.Base64.Bytes]?
        public var data: [String: String]?
        public var immutable: Bool?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?

        public init(
            apiVersion: String? = nil,
            binaryData: [String: IETF.RFC.`4648`.Base64.Bytes]? = nil,
            data: [String: String]? = nil,
            immutable: Bool? = nil,
            kind: String? = nil,
            metadata: Kubernetes.MetaV1ObjectMeta? = nil
        ) {
            self.apiVersion = apiVersion
            self.binaryData = binaryData
            self.data = data
            self.immutable = immutable
            self.kind = kind
            self.metadata = metadata
        }
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Request {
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

extension KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Request {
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

extension KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var pretty: String?

        public init(pretty: String? = nil) {
            self.pretty = pretty
        }
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Request {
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

extension KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("apiVersion")
        public var apiVersion: String?
        @Named("binaryData")
        public var binaryData: [String: IETF.RFC.`4648`.Base64.Bytes]?
        public var data: [String: String]?
        public var immutable: Bool?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?

        public init(
            apiVersion: String? = nil,
            binaryData: [String: IETF.RFC.`4648`.Base64.Bytes]? = nil,
            data: [String: String]? = nil,
            immutable: Bool? = nil,
            kind: String? = nil,
            metadata: Kubernetes.MetaV1ObjectMeta? = nil
        ) {
            self.apiVersion = apiVersion
            self.binaryData = binaryData
            self.data = data
            self.immutable = immutable
            self.kind = kind
            self.metadata = metadata
        }
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Request {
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

extension KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var pretty: String?

        public init(pretty: String? = nil) {
            self.pretty = pretty
        }
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.ConfigMaps.Request {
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
