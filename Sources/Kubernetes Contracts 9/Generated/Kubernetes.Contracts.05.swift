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

extension KubernetesContracts9.Storage.V1.Namespaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CsiStorageCapacities: CsiStorageCapacities.Interface, Sendable {
        public protocol Interface {
            func watch(
                namespace: String,
                _ query: KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Request.ListQuery
            ) async throws(Kubernetes.Failure) -> Async.Sequence.Witness<Kubernetes.MetaV1WatchEvent, Kubernetes.Failure>
            func list(
                namespace: String,
                _ query: KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Request.ListQuery
            ) async throws(Kubernetes.Failure) -> Kubernetes.StorageV1CSIStorageCapacityList
            func create(
                namespace: String,
                _ query: KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Request.CreateQuery,
                _ request: KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Request.Create
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.StorageV1CSIStorageCapacity>
            func deleteCollection(
                namespace: String,
                _ query: KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Request.DeleteCollectionQuery,
                _ request: KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Request.DeleteCollection
            ) async throws(Kubernetes.Failure) -> Kubernetes.StorageV1CSIStorageCapacityList
            func get(
                namespace: String,
                name: String,
                _ query: KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Request.GetQuery
            ) async throws(Kubernetes.Failure) -> Kubernetes.StorageV1CSIStorageCapacity
            func replace(
                namespace: String,
                name: String,
                _ query: KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Request.ReplaceQuery,
                _ request: KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Request.Replace
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.StorageV1CSIStorageCapacity>
            func patch(
                namespace: String,
                name: String,
                _ query: KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Request.PatchQuery,
                _ request: HTTP.Body.Media
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.StorageV1CSIStorageCapacity>
            func delete(
                namespace: String,
                name: String,
                _ query: KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Request.DeleteQuery,
                _ request: KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Request.Delete
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.StorageV1CSIStorageCapacityDeletion>
        }
    }
}

extension KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities: HTTP.Interface {}

extension KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/storage.k8s.io/v1/namespaces"
        \.namespace
        "csistoragecapacities"
        HTTP.Query.form(KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Request.ListQuery.self)
    }
}

extension KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Watch: HTTP.Streaming {
    public typealias Part = Kubernetes.MetaV1WatchEvent

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/storage.k8s.io/v1/namespaces"
        \.namespace
        "csistoragecapacities"
        HTTP.Query.Pair("watch", "true")
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/json"))
        HTTP.Query.form(KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Request.ListQuery.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.lines) }
}

extension KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "apis/storage.k8s.io/v1/namespaces"
        \.namespace
        "csistoragecapacities"
        HTTP.Query.form(KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Request.CreateQuery.self)
        HTTP.Body.json(KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.StorageV1CSIStorageCapacity.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.StorageV1CSIStorageCapacity.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.DeleteCollection: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "apis/storage.k8s.io/v1/namespaces"
        \.namespace
        "csistoragecapacities"
        HTTP.Query.form(KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Request.DeleteCollectionQuery.self)
        HTTP.Body.json(KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Request.DeleteCollection.self)
    }
}

extension KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/storage.k8s.io/v1/namespaces"
        \.namespace
        "csistoragecapacities"
        \.name
        HTTP.Query.form(KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Request.GetQuery.self)
    }
}

extension KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "apis/storage.k8s.io/v1/namespaces"
        \.namespace
        "csistoragecapacities"
        \.name
        HTTP.Query.form(KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Request.ReplaceQuery.self)
        HTTP.Body.json(KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.StorageV1CSIStorageCapacity.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.StorageV1CSIStorageCapacity.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Patch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "apis/storage.k8s.io/v1/namespaces"
        \.namespace
        "csistoragecapacities"
        \.name
        HTTP.Query.form(KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Request.PatchQuery.self)
        HTTP.Body.Media.Coder()
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.StorageV1CSIStorageCapacity.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.StorageV1CSIStorageCapacity.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "apis/storage.k8s.io/v1/namespaces"
        \.namespace
        "csistoragecapacities"
        \.name
        HTTP.Query.form(KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Request.DeleteQuery.self)
        HTTP.Body.json(KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Request.Delete.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.StorageV1CSIStorageCapacityDeletion.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.StorageV1CSIStorageCapacityDeletion.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities {
    public enum Request {}
}

extension KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Request {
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

extension KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Request {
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

extension KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("storageClassName")
        public var storageClassName: String
        @Named("apiVersion")
        public var apiVersion: String?
        public var capacity: String?
        public var kind: String?
        @Named("maximumVolumeSize")
        public var maximumVolumeSize: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        @Named("nodeTopology")
        public var nodeTopology: Kubernetes.MetaV1LabelSelector?

        public init(
            storageClassName: String,
            apiVersion: String? = nil,
            capacity: String? = nil,
            kind: String? = nil,
            maximumVolumeSize: String? = nil,
            metadata: Kubernetes.MetaV1ObjectMeta? = nil,
            nodeTopology: Kubernetes.MetaV1LabelSelector? = nil
        ) {
            self.storageClassName = storageClassName
            self.apiVersion = apiVersion
            self.capacity = capacity
            self.kind = kind
            self.maximumVolumeSize = maximumVolumeSize
            self.metadata = metadata
            self.nodeTopology = nodeTopology
        }
    }
}

extension KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Request {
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

extension KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Request {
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

extension KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var pretty: String?

        public init(pretty: String? = nil) {
            self.pretty = pretty
        }
    }
}

extension KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Request {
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

extension KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("storageClassName")
        public var storageClassName: String
        @Named("apiVersion")
        public var apiVersion: String?
        public var capacity: String?
        public var kind: String?
        @Named("maximumVolumeSize")
        public var maximumVolumeSize: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        @Named("nodeTopology")
        public var nodeTopology: Kubernetes.MetaV1LabelSelector?

        public init(
            storageClassName: String,
            apiVersion: String? = nil,
            capacity: String? = nil,
            kind: String? = nil,
            maximumVolumeSize: String? = nil,
            metadata: Kubernetes.MetaV1ObjectMeta? = nil,
            nodeTopology: Kubernetes.MetaV1LabelSelector? = nil
        ) {
            self.storageClassName = storageClassName
            self.apiVersion = apiVersion
            self.capacity = capacity
            self.kind = kind
            self.maximumVolumeSize = maximumVolumeSize
            self.metadata = metadata
            self.nodeTopology = nodeTopology
        }
    }
}

extension KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Request {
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

extension KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var pretty: String?

        public init(pretty: String? = nil) {
            self.pretty = pretty
        }
    }
}

extension KubernetesContracts9.Storage.V1.Namespaces.CsiStorageCapacities.Request {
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
