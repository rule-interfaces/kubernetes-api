import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1PersistentVolumeClaimSpec: Hashable, Sendable, JSON.Coded {
        @Named("accessModes")
        public var accessModes: [String]?
        @Named("dataSource")
        public var dataSource: Kubernetes.CoreV1TypedLocalObjectReference?
        @Named("dataSourceRef")
        public var dataSourceRef: Kubernetes.CoreV1TypedObjectReference?
        public var resources: Kubernetes.CoreV1VolumeResourceRequirements?
        public var selector: Kubernetes.MetaV1LabelSelector?
        @Named("storageClassName")
        public var storageClassName: String?
        @Named("volumeAttributesClassName")
        public var volumeAttributesClassName: String?
        @Named("volumeMode")
        public var volumeMode: String?
        @Named("volumeName")
        public var volumeName: String?

        public init(
            accessModes: [String]? = nil,
            dataSource: Kubernetes.CoreV1TypedLocalObjectReference? = nil,
            dataSourceRef: Kubernetes.CoreV1TypedObjectReference? = nil,
            resources: Kubernetes.CoreV1VolumeResourceRequirements? = nil,
            selector: Kubernetes.MetaV1LabelSelector? = nil,
            storageClassName: String? = nil,
            volumeAttributesClassName: String? = nil,
            volumeMode: String? = nil,
            volumeName: String? = nil
        ) {
            self.accessModes = accessModes
            self.dataSource = dataSource
            self.dataSourceRef = dataSourceRef
            self.resources = resources
            self.selector = selector
            self.storageClassName = storageClassName
            self.volumeAttributesClassName = volumeAttributesClassName
            self.volumeMode = volumeMode
            self.volumeName = volumeName
        }
    }
}
