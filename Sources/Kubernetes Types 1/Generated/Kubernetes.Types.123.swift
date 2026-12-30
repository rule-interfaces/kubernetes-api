import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1LimitRangeItem: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var `default`: [String: String]?
        @Named("defaultRequest")
        public var defaultRequest: [String: String]?
        public var max: [String: String]?
        @Named("maxLimitRequestRatio")
        public var maxLimitRequestRatio: [String: String]?
        public var min: [String: String]?

        public init(
            type: String,
            default: [String: String]? = nil,
            defaultRequest: [String: String]? = nil,
            max: [String: String]? = nil,
            maxLimitRequestRatio: [String: String]? = nil,
            min: [String: String]? = nil
        ) {
            self.type = type
            self.`default` = `default`
            self.defaultRequest = defaultRequest
            self.max = max
            self.maxLimitRequestRatio = maxLimitRequestRatio
            self.min = min
        }
    }
}
