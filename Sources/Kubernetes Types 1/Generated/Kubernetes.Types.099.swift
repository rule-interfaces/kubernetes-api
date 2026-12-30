import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceV1alpha3DeviceTaintRuleSpec: Hashable, Sendable, JSON.Coded {
        public var taint: Kubernetes.ResourceV1alpha3DeviceTaint
        @Named("deviceSelector")
        public var deviceSelector: Kubernetes.ResourceV1alpha3DeviceTaintSelector?

        public init(taint: Kubernetes.ResourceV1alpha3DeviceTaint, deviceSelector: Kubernetes.ResourceV1alpha3DeviceTaintSelector? = nil) {
            self.taint = taint
            self.deviceSelector = deviceSelector
        }
    }
}
