public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SchedulingV1beta1CompositePodGroupSchedulingConstraints: Hashable, Sendable, JSON.Coded {
        public var topology: [Kubernetes.SchedulingV1beta1TopologyConstraint]?

        public init(topology: [Kubernetes.SchedulingV1beta1TopologyConstraint]? = nil) {
            self.topology = topology
        }
    }
}
