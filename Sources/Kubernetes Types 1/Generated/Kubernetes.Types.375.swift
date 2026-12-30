public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SchedulingV1WorkloadPodGroupSchedulingConstraints: Hashable, Sendable, JSON.Coded {
        public var topology: [Kubernetes.SchedulingV1WorkloadTopologyConstraint]?

        public init(topology: [Kubernetes.SchedulingV1WorkloadTopologyConstraint]? = nil) {
            self.topology = topology
        }
    }
}
