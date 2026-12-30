import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1LifecycleHandler: Hashable, Sendable, JSON.Coded {
        public var exec: Kubernetes.CoreV1ExecAction?
        @Named("httpGet")
        public var httpGet: Kubernetes.CoreV1HTTPGetAction?
        public var sleep: Kubernetes.CoreV1SleepAction?
        @Named("tcpSocket")
        public var tcpSocket: Kubernetes.CoreV1TCPSocketAction?

        public init(
            exec: Kubernetes.CoreV1ExecAction? = nil,
            httpGet: Kubernetes.CoreV1HTTPGetAction? = nil,
            sleep: Kubernetes.CoreV1SleepAction? = nil,
            tcpSocket: Kubernetes.CoreV1TCPSocketAction? = nil
        ) {
            self.exec = exec
            self.httpGet = httpGet
            self.sleep = sleep
            self.tcpSocket = tcpSocket
        }
    }
}
