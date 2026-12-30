public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SchedulingV1alpha3CompositePodGroupSchedulingConstraints: Hashable, Sendable, JSON.Coded {
        public var topology: [Kubernetes.SchedulingV1alpha3TopologyConstraint]?

        public init(topology: [Kubernetes.SchedulingV1alpha3TopologyConstraint]? = nil) {
            self.topology = topology
        }
    }
}
