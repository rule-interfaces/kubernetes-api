import Coder_Macros
public import JSON
public import JSON_Macros

extension Kubernetes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreV1LinuxContainerUser: Hashable, Sendable, JSON.Coded {
        public var gid: Int64
        public var uid: Int64
        @Named("supplementalGroups")
        public var supplementalGroups: [Int64]?

        public init(gid: Int64, uid: Int64, supplementalGroups: [Int64]? = nil) {
            self.gid = gid
            self.uid = uid
            self.supplementalGroups = supplementalGroups
        }
    }
}
