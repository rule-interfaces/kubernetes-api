import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1ConfigMapNodeConfigSource: Hashable, Sendable, JSON.Coded {
        @Named("kubeletConfigKey")
        public var kubeletConfigKey: String
        public var name: String
        public var namespace: String
        @Named("resourceVersion")
        public var resourceVersion: String?
        public var uid: String?

        public init(kubeletConfigKey: String, name: String, namespace: String, resourceVersion: String? = nil, uid: String? = nil) {
            self.kubeletConfigKey = kubeletConfigKey
            self.name = name
            self.namespace = namespace
            self.resourceVersion = resourceVersion
            self.uid = uid
        }
    }
}
