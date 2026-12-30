import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiserverinternalV1alpha1StorageVersionStatus: Hashable, Sendable, JSON.Coded {
        @Named("commonEncodingVersion")
        public var commonEncodingVersion: String?
        public var conditions: [Kubernetes.ApiserverinternalV1alpha1StorageVersionCondition]?
        @Named("storageVersions")
        public var storageVersions: [Kubernetes.ApiserverinternalV1alpha1ServerStorageVersion]?

        public init(
            commonEncodingVersion: String? = nil,
            conditions: [Kubernetes.ApiserverinternalV1alpha1StorageVersionCondition]? = nil,
            storageVersions: [Kubernetes.ApiserverinternalV1alpha1ServerStorageVersion]? = nil
        ) {
            self.commonEncodingVersion = commonEncodingVersion
            self.conditions = conditions
            self.storageVersions = storageVersions
        }
    }
}
