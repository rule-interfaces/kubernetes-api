import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1NodePodPreemptionPolicy: Hashable, Sendable, JSON.Coded {
        @Named("disableResizePreemption")
        public var disableResizePreemption: [String]?

        public init(disableResizePreemption: [String]? = nil) {
            self.disableResizePreemption = disableResizePreemption
        }
    }
}
