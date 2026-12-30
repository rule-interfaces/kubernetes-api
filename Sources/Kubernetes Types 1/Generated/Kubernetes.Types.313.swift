import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1Probe: Hashable, Sendable, JSON.Coded {
        public var exec: Kubernetes.CoreV1ExecAction?
        @Named("failureThreshold")
        public var failureThreshold: Int32?
        public var grpc: Kubernetes.CoreV1GRPCAction?
        @Named("httpGet")
        public var httpGet: Kubernetes.CoreV1HTTPGetAction?
        @Named("initialDelaySeconds")
        public var initialDelaySeconds: Int32?
        @Named("periodSeconds")
        public var periodSeconds: Int32?
        @Named("successThreshold")
        public var successThreshold: Int32?
        @Named("tcpSocket")
        public var tcpSocket: Kubernetes.CoreV1TCPSocketAction?
        @Named("terminationGracePeriodSeconds")
        public var terminationGracePeriodSeconds: Int64?
        @Named("timeoutSeconds")
        public var timeoutSeconds: Int32?

        public init(
            exec: Kubernetes.CoreV1ExecAction? = nil,
            failureThreshold: Int32? = nil,
            grpc: Kubernetes.CoreV1GRPCAction? = nil,
            httpGet: Kubernetes.CoreV1HTTPGetAction? = nil,
            initialDelaySeconds: Int32? = nil,
            periodSeconds: Int32? = nil,
            successThreshold: Int32? = nil,
            tcpSocket: Kubernetes.CoreV1TCPSocketAction? = nil,
            terminationGracePeriodSeconds: Int64? = nil,
            timeoutSeconds: Int32? = nil
        ) {
            self.exec = exec
            self.failureThreshold = failureThreshold
            self.grpc = grpc
            self.httpGet = httpGet
            self.initialDelaySeconds = initialDelaySeconds
            self.periodSeconds = periodSeconds
            self.successThreshold = successThreshold
            self.tcpSocket = tcpSocket
            self.terminationGracePeriodSeconds = terminationGracePeriodSeconds
            self.timeoutSeconds = timeoutSeconds
        }
    }
}
