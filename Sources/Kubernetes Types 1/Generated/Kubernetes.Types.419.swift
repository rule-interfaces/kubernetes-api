public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1beta2DeviceAttribute: Hashable, Sendable, JSON.Coded {
        public var bool: Bool?
        public var bools: [Bool]?
        public var int: Int64?
        public var ints: [Int64]?
        public var string: String?
        public var strings: [String]?
        public var version: String?
        public var versions: [String]?

        public init(
            bool: Bool? = nil,
            bools: [Bool]? = nil,
            int: Int64? = nil,
            ints: [Int64]? = nil,
            string: String? = nil,
            strings: [String]? = nil,
            version: String? = nil,
            versions: [String]? = nil
        ) {
            self.bool = bool
            self.bools = bools
            self.int = int
            self.ints = ints
            self.string = string
            self.strings = strings
            self.version = version
            self.versions = versions
        }
    }
}
