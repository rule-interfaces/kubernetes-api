public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1PreferredSchedulingTerm: Hashable, Sendable, JSON.Coded {
        public var preference: Kubernetes.CoreV1NodeSelectorTerm
        public var weight: Int32

        public init(preference: Kubernetes.CoreV1NodeSelectorTerm, weight: Int32) {
            self.preference = preference
            self.weight = weight
        }
    }
}
