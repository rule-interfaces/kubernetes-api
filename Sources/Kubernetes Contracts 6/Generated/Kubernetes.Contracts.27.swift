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

extension KubernetesContracts6.Discovery.V1.Namespaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EndpointSlices: EndpointSlices.Interface, Sendable {
        public protocol Interface {
            func watch(
                namespace: String,
                _ query: KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Request.ListQuery
            ) async throws(Kubernetes.Failure) -> Async.Sequence.Witness<Kubernetes.MetaV1WatchEvent, Kubernetes.Failure>
            func list(
                namespace: String,
                _ query: KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Request.ListQuery
            ) async throws(Kubernetes.Failure) -> Kubernetes.DiscoveryV1EndpointSliceList
            func create(
                namespace: String,
                _ query: KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Request.CreateQuery,
                _ request: KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Request.Create
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.DiscoveryV1EndpointSlice>
            func deleteCollection(
                namespace: String,
                _ query: KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Request.DeleteCollectionQuery,
                _ request: KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Request.DeleteCollection
            ) async throws(Kubernetes.Failure) -> Kubernetes.DiscoveryV1EndpointSliceList
            func get(
                namespace: String,
                name: String,
                _ query: KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Request.GetQuery
            ) async throws(Kubernetes.Failure) -> Kubernetes.DiscoveryV1EndpointSlice
            func replace(
                namespace: String,
                name: String,
                _ query: KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Request.ReplaceQuery,
                _ request: KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Request.Replace
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.DiscoveryV1EndpointSlice>
            func patch(
                namespace: String,
                name: String,
                _ query: KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Request.PatchQuery,
                _ request: HTTP.Body.Media
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.DiscoveryV1EndpointSlice>
            func delete(
                namespace: String,
                name: String,
                _ query: KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Request.DeleteQuery,
                _ request: KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Request.Delete
            ) async throws(Kubernetes.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Kubernetes.DiscoveryV1EndpointSliceDeletion>
        }
    }
}

extension KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices: HTTP.Interface {}

extension KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/discovery.k8s.io/v1/namespaces"
        \.namespace
        "endpointslices"
        HTTP.Query.form(KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Request.ListQuery.self)
    }
}

extension KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Watch: HTTP.Streaming {
    public typealias Part = Kubernetes.MetaV1WatchEvent

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/discovery.k8s.io/v1/namespaces"
        \.namespace
        "endpointslices"
        HTTP.Query.Pair("watch", "true")
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/json"))
        HTTP.Query.form(KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Request.ListQuery.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.lines) }
}

extension KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "apis/discovery.k8s.io/v1/namespaces"
        \.namespace
        "endpointslices"
        HTTP.Query.form(KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Request.CreateQuery.self)
        HTTP.Body.json(KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.DiscoveryV1EndpointSlice.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.DiscoveryV1EndpointSlice.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.DeleteCollection: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "apis/discovery.k8s.io/v1/namespaces"
        \.namespace
        "endpointslices"
        HTTP.Query.form(KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Request.DeleteCollectionQuery.self)
        HTTP.Body.json(KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Request.DeleteCollection.self)
    }
}

extension KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "apis/discovery.k8s.io/v1/namespaces"
        \.namespace
        "endpointslices"
        \.name
        HTTP.Query.form(KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Request.GetQuery.self)
    }
}

extension KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "apis/discovery.k8s.io/v1/namespaces"
        \.namespace
        "endpointslices"
        \.name
        HTTP.Query.form(KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Request.ReplaceQuery.self)
        HTTP.Body.json(KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.DiscoveryV1EndpointSlice.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.DiscoveryV1EndpointSlice.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Patch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "apis/discovery.k8s.io/v1/namespaces"
        \.namespace
        "endpointslices"
        \.name
        HTTP.Query.form(KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Request.PatchQuery.self)
        HTTP.Body.Media.Coder()
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.DiscoveryV1EndpointSlice.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.DiscoveryV1EndpointSlice.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "apis/discovery.k8s.io/v1/namespaces"
        \.namespace
        "endpointslices"
        \.name
        HTTP.Query.form(KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Request.DeleteQuery.self)
        HTTP.Body.json(KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Request.Delete.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Kubernetes.DiscoveryV1EndpointSliceDeletion.Codec>>, Kubernetes.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Kubernetes.DiscoveryV1EndpointSliceDeletion.coder)), or: Kubernetes.Failure.refusal)
    }
}

extension KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices {
    public enum Request {}
}

extension KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Request {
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

extension KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Request {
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

extension KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("addressType")
        public var addressType: String
        @Named("apiVersion")
        public var apiVersion: String?
        public var endpoints: [Kubernetes.DiscoveryV1Endpoint]?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        public var ports: [Kubernetes.DiscoveryV1EndpointPort]?

        public init(
            addressType: String,
            apiVersion: String? = nil,
            endpoints: [Kubernetes.DiscoveryV1Endpoint]? = nil,
            kind: String? = nil,
            metadata: Kubernetes.MetaV1ObjectMeta? = nil,
            ports: [Kubernetes.DiscoveryV1EndpointPort]? = nil
        ) {
            self.addressType = addressType
            self.apiVersion = apiVersion
            self.endpoints = endpoints
            self.kind = kind
            self.metadata = metadata
            self.ports = ports
        }
    }
}

extension KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Request {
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

extension KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Request {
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

extension KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var pretty: String?

        public init(pretty: String? = nil) {
            self.pretty = pretty
        }
    }
}

extension KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Request {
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

extension KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("addressType")
        public var addressType: String
        @Named("apiVersion")
        public var apiVersion: String?
        public var endpoints: [Kubernetes.DiscoveryV1Endpoint]?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?
        public var ports: [Kubernetes.DiscoveryV1EndpointPort]?

        public init(
            addressType: String,
            apiVersion: String? = nil,
            endpoints: [Kubernetes.DiscoveryV1Endpoint]? = nil,
            kind: String? = nil,
            metadata: Kubernetes.MetaV1ObjectMeta? = nil,
            ports: [Kubernetes.DiscoveryV1EndpointPort]? = nil
        ) {
            self.addressType = addressType
            self.apiVersion = apiVersion
            self.endpoints = endpoints
            self.kind = kind
            self.metadata = metadata
            self.ports = ports
        }
    }
}

extension KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Request {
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

extension KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var pretty: String?

        public init(pretty: String? = nil) {
            self.pretty = pretty
        }
    }
}

extension KubernetesContracts6.Discovery.V1.Namespaces.EndpointSlices.Request {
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
