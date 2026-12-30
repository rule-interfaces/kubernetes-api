public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1ContainerState: Hashable, Sendable, JSON.Coded {
        public var running: Kubernetes.CoreV1ContainerStateRunning?
        public var terminated: Kubernetes.CoreV1ContainerStateTerminated?
        public var waiting: Kubernetes.CoreV1ContainerStateWaiting?

        public init(running: Kubernetes.CoreV1ContainerStateRunning? = nil, terminated: Kubernetes.CoreV1ContainerStateTerminated? = nil, waiting: Kubernetes.CoreV1ContainerStateWaiting? = nil) {
            self.running = running
            self.terminated = terminated
            self.waiting = waiting
        }
    }
}
