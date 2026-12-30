import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1ObjectReference: Hashable, Sendable, JSON.Coded {
        @Named("apiVersion")
        public var apiVersion: String?
        @Named("fieldPath")
        public var fieldPath: String?
        public var kind: String?
        public var name: String?
        public var namespace: String?
        @Named("resourceVersion")
        public var resourceVersion: String?
        public var uid: String?

        public init(apiVersion: String? = nil, fieldPath: String? = nil, kind: String? = nil, name: String? = nil, namespace: String? = nil, resourceVersion: String? = nil, uid: String? = nil) {
            self.apiVersion = apiVersion
            self.fieldPath = fieldPath
            self.kind = kind
            self.name = name
            self.namespace = namespace
            self.resourceVersion = resourceVersion
            self.uid = uid
        }
    }
}
