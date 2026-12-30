import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1beta2NetworkDeviceData: Hashable, Sendable, JSON.Coded {
        @Named("hardwareAddress")
        public var hardwareAddress: String?
        @Named("interfaceName")
        public var interfaceName: String?
        public var ips: [String]?

        public init(hardwareAddress: String? = nil, interfaceName: String? = nil, ips: [String]? = nil) {
            self.hardwareAddress = hardwareAddress
            self.interfaceName = interfaceName
            self.ips = ips
        }
    }
}
