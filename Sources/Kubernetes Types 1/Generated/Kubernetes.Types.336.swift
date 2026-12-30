import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1ImageVolumeSource: Hashable, Sendable, JSON.Coded {
        @Named("pullPolicy")
        public var pullPolicy: String?
        public var reference: String?

        public init(pullPolicy: String? = nil, reference: String? = nil) {
            self.pullPolicy = pullPolicy
            self.reference = reference
        }
    }
}
