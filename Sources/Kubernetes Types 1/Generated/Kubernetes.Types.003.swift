public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetaV1ObjectMeta: Hashable, Sendable, JSON.Coded {
        public var annotations: [String: String]?
        @Named("creationTimestamp")
        public var creationTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("deletionGracePeriodSeconds")
        public var deletionGracePeriodSeconds: Int64?
        @Named("deletionTimestamp")
        public var deletionTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var finalizers: [String]?
        @Named("generateName")
        public var generateName: String?
        public var generation: Int64?
        public var labels: [String: String]?
        @Named("managedFields")
        public var managedFields: [Kubernetes.MetaV1ManagedFieldsEntry]?
        public var name: String?
        public var namespace: String?
        @Named("ownerReferences")
        public var ownerReferences: [Kubernetes.MetaV1OwnerReference]?
        @Named("resourceVersion")
        public var resourceVersion: String?
        @Named("selfLink")
        public var selfLink: String?
        public var uid: String?

        public init(
            annotations: [String: String]? = nil,
            creationTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deletionGracePeriodSeconds: Int64? = nil,
            deletionTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            finalizers: [String]? = nil,
            generateName: String? = nil,
            generation: Int64? = nil,
            labels: [String: String]? = nil,
            managedFields: [Kubernetes.MetaV1ManagedFieldsEntry]? = nil,
            name: String? = nil,
            namespace: String? = nil,
            ownerReferences: [Kubernetes.MetaV1OwnerReference]? = nil,
            resourceVersion: String? = nil,
            selfLink: String? = nil,
            uid: String? = nil
        ) {
            self.annotations = annotations
            self.creationTimestamp = creationTimestamp
            self.deletionGracePeriodSeconds = deletionGracePeriodSeconds
            self.deletionTimestamp = deletionTimestamp
            self.finalizers = finalizers
            self.generateName = generateName
            self.generation = generation
            self.labels = labels
            self.managedFields = managedFields
            self.name = name
            self.namespace = namespace
            self.ownerReferences = ownerReferences
            self.resourceVersion = resourceVersion
            self.selfLink = selfLink
            self.uid = uid
        }
    }
}
