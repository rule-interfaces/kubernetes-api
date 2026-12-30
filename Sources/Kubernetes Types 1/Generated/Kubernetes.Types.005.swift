import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetaV1Preconditions: Hashable, Sendable, JSON.Coded {
        @Named("resourceVersion")
        public var resourceVersion: String?
        public var uid: String?

        public init(resourceVersion: String? = nil, uid: String? = nil) {
            self.resourceVersion = resourceVersion
            self.uid = uid
        }
    }
}
