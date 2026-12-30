import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1QuobyteVolumeSource: Hashable, Sendable, JSON.Coded {
        public var registry: String
        public var volume: String
        public var group: String?
        @Named("readOnly")
        public var readOnly: Bool?
        public var tenant: String?
        public var user: String?

        public init(registry: String, volume: String, group: String? = nil, readOnly: Bool? = nil, tenant: String? = nil, user: String? = nil) {
            self.registry = registry
            self.volume = volume
            self.group = group
            self.readOnly = readOnly
            self.tenant = tenant
            self.user = user
        }
    }
}
