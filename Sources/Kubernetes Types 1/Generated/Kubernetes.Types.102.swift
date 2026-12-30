import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1beta2DeviceTaintRuleSpec: Hashable, Sendable, JSON.Coded {
        public var taint: Kubernetes.ResourceV1beta2DeviceTaint
        @Named("deviceSelector")
        public var deviceSelector: Kubernetes.ResourceV1beta2DeviceTaintSelector?

        public init(taint: Kubernetes.ResourceV1beta2DeviceTaint, deviceSelector: Kubernetes.ResourceV1beta2DeviceTaintSelector? = nil) {
            self.taint = taint
            self.deviceSelector = deviceSelector
        }
    }
}
