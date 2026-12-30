import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1PodSchedulingGate: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1PodSchedulingGroup: Hashable, Sendable, JSON.Coded {
        @Named("podGroupName")
        public var podGroupName: String?

        public init(podGroupName: String? = nil) {
            self.podGroupName = podGroupName
        }
    }
}
