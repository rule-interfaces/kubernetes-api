public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SchedulingV1alpha3CompositePodGroupSchedulingPolicy: Hashable, Sendable, JSON.Coded {
        public var basic: JSON?
        public var gang: Kubernetes.SchedulingV1alpha3CompositeGangSchedulingPolicy?

        public init(basic: JSON? = nil, gang: Kubernetes.SchedulingV1alpha3CompositeGangSchedulingPolicy? = nil) {
            self.basic = basic
            self.gang = gang
        }
    }
}
