import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1PersistentVolumeClaimVolumeSource: Hashable, Sendable, JSON.Coded {
        @Named("claimName")
        public var claimName: String
        @Named("readOnly")
        public var readOnly: Bool?

        public init(claimName: String, readOnly: Bool? = nil) {
            self.claimName = claimName
            self.readOnly = readOnly
        }
    }
}
