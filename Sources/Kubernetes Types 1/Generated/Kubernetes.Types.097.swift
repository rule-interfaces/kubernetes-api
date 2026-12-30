import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1DeviceTaintRuleSpec: Hashable, Sendable, JSON.Coded {
        public var taint: Kubernetes.ResourceV1DeviceTaint
        @Named("deviceSelector")
        public var deviceSelector: Kubernetes.ResourceV1DeviceTaintSelector?

        public init(taint: Kubernetes.ResourceV1DeviceTaint, deviceSelector: Kubernetes.ResourceV1DeviceTaintSelector? = nil) {
            self.taint = taint
            self.deviceSelector = deviceSelector
        }
    }
}
