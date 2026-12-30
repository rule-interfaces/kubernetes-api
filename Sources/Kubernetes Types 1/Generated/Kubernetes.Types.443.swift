import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1SecurityProfileOCI: Hashable, Sendable, JSON.Coded {
        public var ref: String
        @Named("baseProfile")
        public var baseProfile: Kubernetes.CoreV1SecurityProfileOCIBase?

        public init(ref: String, baseProfile: Kubernetes.CoreV1SecurityProfileOCIBase? = nil) {
            self.ref = ref
            self.baseProfile = baseProfile
        }
    }
}
