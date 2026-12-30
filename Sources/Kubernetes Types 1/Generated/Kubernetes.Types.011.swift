public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake)
    public struct CoreV1LimitRangeSpec: Hashable, Sendable, JSON.Coded {
        public var limits: [Kubernetes.CoreV1LimitRangeItem]?

        public init(limits: [Kubernetes.CoreV1LimitRangeItem]? = nil) {
            self.limits = limits
        }
    }
}
