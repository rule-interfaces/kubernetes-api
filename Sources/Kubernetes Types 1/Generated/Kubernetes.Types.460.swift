import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoscalingV2HPAScalingPolicy: Hashable, Sendable, JSON.Coded {
        @Named("periodSeconds")
        public var periodSeconds: Int32
        public var type: String
        public var value: Int32

        public init(periodSeconds: Int32, type: String, value: Int32) {
            self.periodSeconds = periodSeconds
            self.type = type
            self.value = value
        }
    }
}
