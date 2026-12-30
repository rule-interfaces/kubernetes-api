import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1beta2DeviceToleration: Hashable, Sendable, JSON.Coded {
        public var effect: String?
        public var key: String?
        public var `operator`: String?
        @Named("tolerationSeconds")
        public var tolerationSeconds: Int64?
        public var value: String?

        public init(effect: String? = nil, key: String? = nil, operator: String? = nil, tolerationSeconds: Int64? = nil, value: String? = nil) {
            self.effect = effect
            self.key = key
            self.`operator` = `operator`
            self.tolerationSeconds = tolerationSeconds
            self.value = value
        }
    }
}
