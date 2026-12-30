import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoscalingV2MetricTarget: Hashable, Sendable, JSON.Coded {
        public var type: String
        @Named("averageUtilization")
        public var averageUtilization: Int32?
        @Named("averageValue")
        public var averageValue: String?
        public var value: String?

        public init(type: String, averageUtilization: Int32? = nil, averageValue: String? = nil, value: String? = nil) {
            self.type = type
            self.averageUtilization = averageUtilization
            self.averageValue = averageValue
            self.value = value
        }
    }
}
