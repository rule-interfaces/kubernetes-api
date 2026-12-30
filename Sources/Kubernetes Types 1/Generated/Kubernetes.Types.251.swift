import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiserverinternalV1alpha1ServerStorageVersion: Hashable, Sendable, JSON.Coded {
        @Named("apiServerID")
        public var apiServerId: String
        @Named("decodableVersions")
        public var decodableVersions: [String]
        @Named("encodingVersion")
        public var encodingVersion: String
        @Named("servedVersions")
        public var servedVersions: [String]?

        public init(apiServerId: String, decodableVersions: [String], encodingVersion: String, servedVersions: [String]? = nil) {
            self.apiServerId = apiServerId
            self.decodableVersions = decodableVersions
            self.encodingVersion = encodingVersion
            self.servedVersions = servedVersions
        }
    }
}
