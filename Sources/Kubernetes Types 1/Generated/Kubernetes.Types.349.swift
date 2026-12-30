import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1ClientIPConfig: Hashable, Sendable, JSON.Coded {
        @Named("timeoutSeconds")
        public var timeoutSeconds: Int32?

        public init(timeoutSeconds: Int32? = nil) {
            self.timeoutSeconds = timeoutSeconds
        }
    }
}
