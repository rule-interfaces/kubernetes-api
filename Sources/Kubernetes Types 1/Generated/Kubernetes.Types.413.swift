public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1beta2OpaqueDeviceConfiguration: Hashable, Sendable, JSON.Coded {
        public var driver: String
        public var parameters: JSON

        public init(driver: String, parameters: JSON) {
            self.driver = driver
            self.parameters = parameters
        }
    }
}
