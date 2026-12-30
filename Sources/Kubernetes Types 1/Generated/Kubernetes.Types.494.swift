import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1SecurityProfileOCIBase: Hashable, Sendable, JSON.Coded {
        public var type: String
        @Named("localhostProfile")
        public var localhostProfile: String?

        public init(type: String, localhostProfile: String? = nil) {
            self.type = type
            self.localhostProfile = localhostProfile
        }
    }
}
