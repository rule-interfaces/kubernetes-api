import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1SeccompProfile: Hashable, Sendable, JSON.Coded {
        public var type: String
        @Named("localhostProfile")
        public var localhostProfile: String?
        public var oci: Kubernetes.CoreV1SecurityProfileOCI?

        public init(type: String, localhostProfile: String? = nil, oci: Kubernetes.CoreV1SecurityProfileOCI? = nil) {
            self.type = type
            self.localhostProfile = localhostProfile
            self.oci = oci
        }
    }
}
