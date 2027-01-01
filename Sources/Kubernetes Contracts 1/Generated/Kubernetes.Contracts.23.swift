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
    public struct Secrets: Secrets.Interface, Sendable {
        public protocol Interface {
            func watch(
                namespace: String,
                _ query: KubernetesContracts1.Core.V1.Namespaces.Secrets.Request.ListQuery
            ) async throws(Kubernetes.Failure) -> Async.Sequence.Witness<Kubernetes.MetaV1WatchEvent, Kubernetes.Failure>
            func list(namespace: String, _ query: KubernetesContracts1.Core.V1.Namespaces.Secrets.Request.ListQuery) async throws(Kubernetes.Failure) -> Kubernetes.CoreV1SecretList
            func create(
                namespace: String,
                _ query: KubernetesContracts1.Core.V1.Namespaces.Secrets.Request.CreateQuery,
                _ request: KubernetesContracts1.Core.V1.Namespaces.Secrets.Request.Create
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CoreV1Secret>
            func deleteCollection(
                namespace: String,
                _ query: KubernetesContracts1.Core.V1.Namespaces.Secrets.Request.DeleteCollectionQuery,
                _ request: KubernetesContracts1.Core.V1.Namespaces.Secrets.Request.DeleteCollection
            ) async throws(Kubernetes.Failure) -> Kubernetes.CoreV1SecretList
            func get(namespace: String, name: String, _ query: KubernetesContracts1.Core.V1.Namespaces.Secrets.Request.GetQuery) async throws(Kubernetes.Failure) -> Kubernetes.CoreV1Secret
            func replace(
                namespace: String,
                name: String,
                _ query: KubernetesContracts1.Core.V1.Namespaces.Secrets.Request.ReplaceQuery,
                _ request: KubernetesContracts1.Core.V1.Namespaces.Secrets.Request.Replace
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CoreV1Secret>
            func patch(
                namespace: String,
                name: String,
                _ query: KubernetesContracts1.Core.V1.Namespaces.Secrets.Request.PatchQuery,
                _ request: HTTP.Body.Media
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CoreV1Secret>
            func delete(
                namespace: String,
                name: String,
                _ query: KubernetesContracts1.Core.V1.Namespaces.Secrets.Request.DeleteQuery,
                _ request: KubernetesContracts1.Core.V1.Namespaces.Secrets.Request.Delete
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.CoreV1SecretDeletion>
        }
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Secrets: HTTP.Interface {}

extension KubernetesContracts1.Core.V1.Namespaces.Secrets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/namespaces"
        \.namespace
        "secrets"
        HTTP.Query.form(KubernetesContracts1.Core.V1.Namespaces.Secrets.Request.ListQuery.self)
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Secrets.Watch: HTTP.Streaming {
    public typealias Part = Kubernetes.MetaV1WatchEvent

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/namespaces"
        \.namespace
        "secrets"
        HTTP.Query.Pair("watch", "true")
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/json"))
        HTTP.Query.form(KubernetesContracts1.Core.V1.Namespaces.Secrets.Request.ListQuery.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.lines) }
}

extension KubernetesContracts1.Core.V1.Namespaces.Secrets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/namespaces"
        \.namespace
        "secrets"
        HTTP.Query.form(KubernetesContracts1.Core.V1.Namespaces.Secrets.Request.CreateQuery.self)
        HTTP.Body.json(KubernetesContracts1.Core.V1.Namespaces.Secrets.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.CoreV1Secret.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.CoreV1Secret.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Secrets.DeleteCollection: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/namespaces"
        \.namespace
        "secrets"
        HTTP.Query.form(KubernetesContracts1.Core.V1.Namespaces.Secrets.Request.DeleteCollectionQuery.self)
        HTTP.Body.json(KubernetesContracts1.Core.V1.Namespaces.Secrets.Request.DeleteCollection.self)
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Secrets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/namespaces"
        \.namespace
        "secrets"
        \.name
        HTTP.Query.form(KubernetesContracts1.Core.V1.Namespaces.Secrets.Request.GetQuery.self)
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Secrets.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/namespaces"
        \.namespace
        "secrets"
        \.name
        HTTP.Query.form(KubernetesContracts1.Core.V1.Namespaces.Secrets.Request.ReplaceQuery.self)
        HTTP.Body.json(KubernetesContracts1.Core.V1.Namespaces.Secrets.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.CoreV1Secret.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.CoreV1Secret.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Secrets.Patch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/namespaces"
        \.namespace
        "secrets"
        \.name
        HTTP.Query.form(KubernetesContracts1.Core.V1.Namespaces.Secrets.Request.PatchQuery.self)
        HTTP.Body.Media.Coder()
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.CoreV1Secret.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.CoreV1Secret.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Secrets.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/namespaces"
        \.namespace
        "secrets"
        \.name
        HTTP.Query.form(KubernetesContracts1.Core.V1.Namespaces.Secrets.Request.DeleteQuery.self)
        HTTP.Body.json(KubernetesContracts1.Core.V1.Namespaces.Secrets.Request.Delete.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.CoreV1SecretDeletion.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.CoreV1SecretDeletion.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Secrets {
    public enum Request {}
}

extension KubernetesContracts1.Core.V1.Namespaces.Secrets.Request {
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

extension KubernetesContracts1.Core.V1.Namespaces.Secrets.Request {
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

extension KubernetesContracts1.Core.V1.Namespaces.Secrets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("apiVersion")
        public var apiVersion: String?
        public var data: [String: IETF.RFC.`4648`.Base64.Bytes]?
        public var immutable: Bool?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        @Named("stringData")
        public var stringData: [String: String]?
        public var type: String?

        public init(
            apiVersion: String? = nil,
            data: [String: IETF.RFC.`4648`.Base64.Bytes]? = nil,
            immutable: Bool? = nil,
            kind: String? = nil,
            metadata: Kubernetes.MetaV1ObjectMeta? = nil,
            stringData: [String: String]? = nil,
            type: String? = nil
        ) {
            self.apiVersion = apiVersion
            self.data = data
            self.immutable = immutable
            self.kind = kind
            self.metadata = metadata
            self.stringData = stringData
            self.type = type
        }
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Secrets.Request {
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

extension KubernetesContracts1.Core.V1.Namespaces.Secrets.Request {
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

extension KubernetesContracts1.Core.V1.Namespaces.Secrets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var pretty: String?

        public init(pretty: String? = nil) {
            self.pretty = pretty
        }
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Secrets.Request {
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

extension KubernetesContracts1.Core.V1.Namespaces.Secrets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("apiVersion")
        public var apiVersion: String?
        public var data: [String: IETF.RFC.`4648`.Base64.Bytes]?
        public var immutable: Bool?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        @Named("stringData")
        public var stringData: [String: String]?
        public var type: String?

        public init(
            apiVersion: String? = nil,
            data: [String: IETF.RFC.`4648`.Base64.Bytes]? = nil,
            immutable: Bool? = nil,
            kind: String? = nil,
            metadata: Kubernetes.MetaV1ObjectMeta? = nil,
            stringData: [String: String]? = nil,
            type: String? = nil
        ) {
            self.apiVersion = apiVersion
            self.data = data
            self.immutable = immutable
            self.kind = kind
            self.metadata = metadata
            self.stringData = stringData
            self.type = type
        }
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Secrets.Request {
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

extension KubernetesContracts1.Core.V1.Namespaces.Secrets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var pretty: String?

        public init(pretty: String? = nil) {
            self.pretty = pretty
        }
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Secrets.Request {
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

extension KubernetesContracts1.Core.V1.Namespaces.Secrets.Request.Create: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "apiVersion": apiVersion as Any,
                "data": data.map { _ in "hidden" } as Any,
                "immutable": immutable as Any,
                "kind": kind as Any,
                "metadata": metadata as Any,
                "stringData": stringData.map { _ in "hidden" } as Any,
                "type": type as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension KubernetesContracts1.Core.V1.Namespaces.Secrets.Request.Replace: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "apiVersion": apiVersion as Any,
                "data": data.map { _ in "hidden" } as Any,
                "immutable": immutable as Any,
                "kind": kind as Any,
                "metadata": metadata as Any,
                "stringData": stringData.map { _ in "hidden" } as Any,
                "type": type as Any,
            ],
            displayStyle: .struct
        )
    }
}
