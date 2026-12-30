import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StorageV1VolumeAttributesClass: Hashable, Sendable, JSON.Coded {
        @Named("driverName")
        public var driverName: String
        public var parameters: [String: String]
        @Named("apiVersion")
        public var apiVersion: String?
        public var kind: String?
        public var metadata: Kubernetes.MetaV1ObjectMeta?

        public init(driverName: String, parameters: [String: String], apiVersion: String? = nil, kind: String? = nil, metadata: Kubernetes.MetaV1ObjectMeta? = nil) {
            self.driverName = driverName
            self.parameters = parameters
            self.apiVersion = apiVersion
            self.kind = kind
            self.metadata = metadata
        }
    }
}
