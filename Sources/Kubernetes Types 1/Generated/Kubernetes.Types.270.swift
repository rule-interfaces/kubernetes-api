public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1alpha3DeviceTaintSelector: Hashable, Sendable, JSON.Coded {
        public var all: Bool?
        public var device: String?
        public var driver: String?
        public var pool: String?

        public init(all: Bool? = nil, device: String? = nil, driver: String? = nil, pool: String? = nil) {
            self.all = all
            self.device = device
            self.driver = driver
            self.pool = pool
        }
    }
}
