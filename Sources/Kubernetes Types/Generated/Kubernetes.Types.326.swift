import Coder_Macros
public import JSON
public import JSON_Macros
public import Kubernetes_Types_1

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1Lifecycle: Hashable, Sendable, JSON.Coded {
        @Named("postStart")
        public var postStart: Kubernetes.CoreV1LifecycleHandler?
        @Named("preStop")
        public var preStop: Kubernetes.CoreV1LifecycleHandler?
        @Named("stopSignal")
        public var stopSignal: String?

        public init(postStart: Kubernetes.CoreV1LifecycleHandler? = nil, preStop: Kubernetes.CoreV1LifecycleHandler? = nil, stopSignal: String? = nil) {
            self.postStart = postStart
            self.preStop = preStop
            self.stopSignal = stopSignal
        }
    }
}
