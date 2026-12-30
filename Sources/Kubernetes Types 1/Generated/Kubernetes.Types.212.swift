import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetaV1GroupVersionForDiscovery: Hashable, Sendable, JSON.Coded {
        @Named("groupVersion")
        public var groupVersion: String
        public var version: String

        public init(groupVersion: String, version: String) {
            self.groupVersion = groupVersion
            self.version = version
        }
    }
}
