public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1ContainerUser: Hashable, Sendable, JSON.Coded {
        public var linux: Kubernetes.CoreV1LinuxContainerUser?

        public init(linux: Kubernetes.CoreV1LinuxContainerUser? = nil) {
            self.linux = linux
        }
    }
}
