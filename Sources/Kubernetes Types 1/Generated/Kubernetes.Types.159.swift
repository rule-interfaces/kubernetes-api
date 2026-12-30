import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1NodeDaemonEndpoints: Hashable, Sendable, JSON.Coded {
        @Named("kubeletEndpoint")
        public var kubeletEndpoint: Kubernetes.CoreV1DaemonEndpoint?

        public init(kubeletEndpoint: Kubernetes.CoreV1DaemonEndpoint? = nil) {
            self.kubeletEndpoint = kubeletEndpoint
        }
    }
}
